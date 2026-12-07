<?php

namespace App\Http\Controllers;

use App\Models\OfertaCurso;
use App\Support\RelatorioDownload;
use Illuminate\Http\Request;

/**
 * Acompanhamento da execução de cada oferta de curso.
 * Somente disciplinas explicitamente vinculadas à oferta entram nos totais.
 */
class AcompanhamentoOfertaController extends Controller
{
    public function show(Request $request, OfertaCurso $ofertaCurso)
    {
        // Carrega as disciplinas, docentes e períodos sem consultas repetidas.
        $ofertaCurso->load([
            'curso', 'semestre', 'semestreFinal',
            'ofertasDisciplinas.disciplina',
            'ofertasDisciplinas.docente',
            'ofertasDisciplinas.semestre',
        ]);

        // A carga horária da oferta é a soma das disciplinas a ela atribuídas.
        $disciplinas = $ofertaCurso->ofertasDisciplinas
            ->sortBy(fn ($item) => ($item->semestre?->identificador ?? '') . '|' . ($item->disciplina?->nome ?? ''));

        $previstas = (float) $disciplinas->sum('carga_horaria_prevista');
        $cumpridas = (float) $disciplinas->sum('carga_horaria_cumprida');
        $restantes = max(0, $previstas - $cumpridas);
        $percentual = $previstas > 0 ? min(100, ($cumpridas / $previstas) * 100) : 0;

        // Sem disciplinas vinculadas, não é possível atestar integralização.
        $integralizada = $previstas > 0 && $restantes <= 0;

        // US13: o mesmo acompanhamento para baixar em PDF ou planilha.
        if ($formato = RelatorioDownload::formato($request)) {
            $h = fn ($valor) => RelatorioDownload::horas($valor);
            $situacao = $disciplinas->isEmpty() ? 'Sem disciplinas vinculadas' : ($integralizada ? 'Integralizada' : 'Em acompanhamento');
            return RelatorioDownload::responder([
                'titulo' => 'Acompanhamento da oferta de curso',
                'info' => [
                    'Curso: ' . ($ofertaCurso->curso?->nome ?? 'Não informado') . ' · Oferta #' . $ofertaCurso->id,
                    'Início: ' . ($ofertaCurso->semestre?->identificador ?? 'Não informado') . ' · Fim previsto: ' . ($ofertaCurso->semestreFinal?->identificador ?? 'Não informado')
                        . ' · Turmas: ' . $ofertaCurso->quantidade_turmas . ' · Situação cadastrada: ' . $ofertaCurso->situacao,
                ],
                'resumo' => [['Previstas', $h($previstas)], ['Cumpridas', $h($cumpridas)], ['Restantes', $h($restantes)],
                    ['Percentual cumprido', RelatorioDownload::percentual($percentual)], ['Carga horária', $situacao]],
                'secoes' => [[
                    'titulo' => 'Disciplinas da oferta',
                    'colunas' => [['titulo' => 'Período', 'peso' => 0.9], ['titulo' => 'Disciplina', 'peso' => 2.6], ['titulo' => 'Docente', 'peso' => 2.1],
                        ['titulo' => 'Previstas', 'num' => true], ['titulo' => 'Cumpridas', 'num' => true], ['titulo' => 'Restantes', 'num' => true], ['titulo' => 'Percentual', 'num' => true]],
                    'linhas' => $disciplinas->map(function ($item) use ($h) {
                        $p = (float) $item->carga_horaria_prevista;
                        $c = (float) $item->carga_horaria_cumprida;
                        return [$item->semestre?->identificador ?? '-', $item->disciplina?->nome ?? 'Não informada', $item->docente?->nome ?? 'Não atribuído',
                            $h($p), $h($c), $h(max(0, $p - $c)), RelatorioDownload::percentual($p > 0 ? min(100, $c / $p * 100) : 0)];
                    })->values()->all(),
                    'vazio' => 'Nenhuma disciplina está vinculada a esta oferta de curso.',
                ]],
            ], $formato, 'acompanhamento-oferta-' . $ofertaCurso->id);
        }

        return view('ofertas_cursos.acompanhamento', compact(
            'ofertaCurso', 'disciplinas', 'previstas', 'cumpridas',
            'restantes', 'percentual', 'integralizada'
        ));
    }
}
