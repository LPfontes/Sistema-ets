<?php

namespace App\Http\Controllers;

use App\Models\Curso;
use App\Models\Docente;
use App\Models\OfertaCurso;
use App\Models\OfertaDisciplina;
use App\Models\Semestre;
use App\Support\RelatorioDownload;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;

/**
 * Extratos calculados com base nas ofertas de disciplinas.
 * Horas cumpridas são declaradas manualmente, nunca inferidas.
 */
class ExtratoController extends Controller
{
    /** Soma as horas de um conjunto de ofertas. */
    private function totais($ofertas): array
    {
        $previstas = $ofertas->sum('carga_horaria_prevista');
        $cumpridas = $ofertas->sum('carga_horaria_cumprida');
        return ['previstas' => $previstas, 'cumpridas' => $cumpridas,
            'restantes' => max(0, $previstas - $cumpridas)];
    }

    private static function percentualDe(array $totais): float
    {
        return $totais['previstas'] > 0 ? min(100, max(0, $totais['cumpridas'] / $totais['previstas'] * 100)) : 0;
    }

    /** Totais no formato dos cartões de resumo do arquivo baixado. */
    private function resumo(array $totais): array
    {
        return [
            ['Previstas', RelatorioDownload::horas($totais['previstas'])],
            ['Cumpridas', RelatorioDownload::horas($totais['cumpridas'])],
            ['Restantes', RelatorioDownload::horas($totais['restantes'])],
            ['Percentual cumprido', RelatorioDownload::percentual(self::percentualDe($totais))],
        ];
    }

    private function resumoTexto(array $totais): string
    {
        return RelatorioDownload::horas($totais['previstas']) . ' previstas · ' . RelatorioDownload::horas($totais['cumpridas']) . ' cumpridas · '
            . RelatorioDownload::horas($totais['restantes']) . ' restantes · ' . RelatorioDownload::percentual(self::percentualDe($totais)) . ' cumprido';
    }

    /** Previstas, cumpridas, restantes e progresso de uma oferta de disciplina. */
    private function horasDaOferta($item): array
    {
        $previstas = (float) $item->carga_horaria_prevista;
        $cumpridas = (float) $item->carga_horaria_cumprida;
        $percentual = $previstas > 0 ? min(100, max(0, $cumpridas / $previstas * 100)) : 0;
        return [RelatorioDownload::horas($previstas), RelatorioDownload::horas($cumpridas),
            RelatorioDownload::horas(max(0, $previstas - $cumpridas)), RelatorioDownload::percentual($percentual)];
    }

    private function periodoTexto(array $filtros): string
    {
        $inicio = $filtros['inicio'] ?? null;
        $fim = $filtros['fim'] ?? null;
        if (!$inicio && !$fim) return 'Período: todos';
        if ($inicio && $fim) return "Período: de $inicio até $fim";
        return $inicio ? "Período: a partir de $inicio" : "Período: até $fim";
    }

    /** Agrupa por semestre, respeitando filtros opcionais de curso e intervalo. */
    public function semestre(Request $request)
    {
        $filtros = $request->validate([
            'curso_id' => 'nullable|exists:cursos,id',
            'oferta_curso_id' => 'nullable|exists:oferta_cursos,id',
            'inicio' => ['nullable', 'regex:/^\d{4}\.[12]$/'],
            'fim' => ['nullable', 'regex:/^\d{4}\.[12]$/'],
        ]);
        // Completa somente os limites não informados, usando o período da oferta.
        $ofertaSelecionada = !empty($filtros['oferta_curso_id'])
            ? OfertaCurso::with(['semestre', 'semestreFinal'])->find($filtros['oferta_curso_id'])
            : null;
        $inicioOferta = $ofertaSelecionada?->semestre?->identificador;
        $fimOferta = $ofertaSelecionada?->semestreFinal?->identificador;
        $inicio = $filtros['inicio'] ?? $inicioOferta;
        $fim = $filtros['fim'] ?? $fimOferta;
        // Restringe o intervalo aos limites da oferta selecionada.
        if ($inicioOferta && $inicio && strcmp($inicio, $inicioOferta) < 0) $inicio = $inicioOferta;
        if ($fimOferta && $fim && strcmp($fim, $fimOferta) > 0) $fim = $fimOferta;
        if ($inicio && $fim && strcmp($inicio, $fim) > 0) {
            throw ValidationException::withMessages(['inicio' => 'Informe um intervalo válido dentro do período da oferta.']);
        }
        $filtros['inicio'] = $inicio;
        $filtros['fim'] = $fim;
        $consulta = OfertaDisciplina::with(['semestre', 'disciplina.curso', 'docente', 'ofertaCurso']);
        if (!empty($filtros['curso_id'])) {
            $consulta->whereHas('disciplina', fn ($q) => $q->where('curso_id', $filtros['curso_id']));
        }
        if (!empty($filtros['oferta_curso_id'])) {
            $consulta->where('oferta_curso_id', $filtros['oferta_curso_id']);
        }
        if (!empty($filtros['inicio']) || !empty($filtros['fim'])) {
            $consulta->whereHas('semestre', function ($q) use ($filtros) {
                if (!empty($filtros['inicio'])) $q->where('identificador', '>=', $filtros['inicio']);
                if (!empty($filtros['fim'])) $q->where('identificador', '<=', $filtros['fim']);
            });
        }
        $ofertas = $consulta->get();
        $linhas = $ofertas->groupBy(fn ($o) => $o->semestre?->identificador ?? 'Sem período')
            ->sortKeys()->map(fn ($grupo, $periodo) => [
                'periodo' => $periodo, 'totais' => $this->totais($grupo), 'ofertas' => $grupo,
            ]);
        if ($formato = RelatorioDownload::formato($request)) {
            $curso = !empty($filtros['curso_id']) ? Curso::find($filtros['curso_id']) : null;
            $oferta = !empty($filtros['oferta_curso_id']) ? OfertaCurso::with('curso')->find($filtros['oferta_curso_id']) : null;
            $colunas = [['titulo' => 'Disciplina', 'peso' => 2.6], ['titulo' => 'Curso', 'peso' => 2], ['titulo' => 'Oferta', 'peso' => 0.8],
                ['titulo' => 'Docente', 'peso' => 2], ['titulo' => 'Previstas', 'num' => true], ['titulo' => 'Cumpridas', 'num' => true],
                ['titulo' => 'Restantes', 'num' => true], ['titulo' => 'Progresso', 'num' => true]];
            $secoes = $linhas->map(fn ($linha) => [
                'titulo' => $linha['periodo'],
                'subtitulo' => $this->resumoTexto($linha['totais']),
                'colunas' => $colunas,
                'linhas' => $linha['ofertas']->map(fn ($item) => [
                    $item->disciplina?->nome, $item->disciplina?->curso?->nome,
                    $item->oferta_curso_id ? '#' . $item->oferta_curso_id : 'Avulsa',
                    $item->docente?->nome ?? 'Não atribuído', ...$this->horasDaOferta($item),
                ])->values()->all(),
            ])->values()->all();
            return RelatorioDownload::responder([
                'titulo' => 'Extrato de carga horária por semestre',
                'paisagem' => true,
                'info' => [
                    'Curso: ' . ($curso?->nome ?? 'Todos os cursos'),
                    'Oferta de curso: ' . ($oferta ? '#' . $oferta->id . ' — ' . $oferta->curso?->nome : 'Todas (inclusive avulsas)'),
                    $this->periodoTexto($filtros),
                ],
                'resumo' => $this->resumo($this->totais($ofertas)),
                'secoes' => $secoes ?: [['colunas' => $colunas, 'linhas' => [], 'vazio' => 'Nenhuma oferta de disciplina encontrada para os filtros.']],
            ], $formato, 'extrato-por-semestre');
        }
        return view('extratos.semestre', [
            'linhas' => $linhas, 'totais' => $this->totais($ofertas),
            'cursos' => Curso::orderBy('nome')->get(),
            'ofertasCursos' => OfertaCurso::with(['curso', 'semestre', 'semestreFinal'])->latest()->get(),
            'filtros' => $filtros,
        ]);
    }

    /** Extrato por professor com discriminação de todas as disciplinas. */
    public function docente(Request $request)
    {
        $filtros = $request->validate([
            'docente_id' => 'nullable|exists:docentes,id',
            'inicio' => ['nullable', 'regex:/^\d{4}\.[12]$/'],
            'fim' => ['nullable', 'regex:/^\d{4}\.[12]$/'],
        ]);
        $consulta = OfertaDisciplina::with(['semestre', 'disciplina.curso', 'ofertaCurso', 'docente']);
        if (!empty($filtros['docente_id'])) {
            $consulta->where('docente_id', $filtros['docente_id']);
        } else {
            // Não misturar ofertas sem docente atribuído aos totais de professores.
            $consulta->whereNotNull('docente_id');
        }
        if (!empty($filtros['inicio']) || !empty($filtros['fim'])) {
            $consulta->whereHas('semestre', function ($q) use ($filtros) {
                if (!empty($filtros['inicio'])) $q->where('identificador', '>=', $filtros['inicio']);
                if (!empty($filtros['fim'])) $q->where('identificador', '<=', $filtros['fim']);
            });
        }
        $ofertas = $consulta->get();
        $linhas = $ofertas->groupBy('docente_id')->map(fn ($grupo) => [
            'docente' => $grupo->first()->docente,
            'totais' => $this->totais($grupo),
            'ofertas' => $grupo->sortBy(fn ($o) => $o->semestre?->identificador),
        ])->sortBy(fn ($item) => $item['docente']?->nome);
        if ($formato = RelatorioDownload::formato($request)) {
            $docente = !empty($filtros['docente_id']) ? Docente::find($filtros['docente_id']) : null;
            $colunas = [['titulo' => 'Período', 'peso' => 0.9], ['titulo' => 'Disciplina', 'peso' => 2.6], ['titulo' => 'Curso', 'peso' => 2],
                ['titulo' => 'Oferta', 'peso' => 0.8], ['titulo' => 'Previstas', 'num' => true], ['titulo' => 'Cumpridas', 'num' => true],
                ['titulo' => 'Restantes', 'num' => true], ['titulo' => 'Progresso', 'num' => true]];
            $secoes = $linhas->map(fn ($linha) => [
                'titulo' => $linha['docente']?->nome ?? 'Docente não encontrado',
                'subtitulo' => $this->resumoTexto($linha['totais']),
                'colunas' => $colunas,
                'linhas' => $linha['ofertas']->map(fn ($item) => [
                    $item->semestre?->identificador, $item->disciplina?->nome, $item->disciplina?->curso?->nome,
                    $item->oferta_curso_id ? '#' . $item->oferta_curso_id : 'Avulsa', ...$this->horasDaOferta($item),
                ])->values()->all(),
            ])->values()->all();
            return RelatorioDownload::responder([
                'titulo' => 'Extrato de carga horária por docente',
                'paisagem' => true,
                'info' => ['Docente: ' . ($docente?->nome ?? 'Todos os docentes'), $this->periodoTexto($filtros)],
                'resumo' => $this->resumo($this->totais($ofertas)),
                'secoes' => $secoes ?: [['colunas' => $colunas, 'linhas' => [], 'vazio' => 'Nenhuma oferta atribuída a docente encontrada.']],
            ], $formato, 'extrato-por-docente');
        }
        return view('extratos.docente', [
            'linhas' => $linhas, 'totais' => $this->totais($ofertas),
            'docentes' => Docente::orderBy('nome')->get(), 'filtros' => $filtros,
        ]);
    }
}
