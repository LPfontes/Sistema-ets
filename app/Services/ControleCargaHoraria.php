<?php
namespace App\Services;
use App\Models\Disciplina;
use App\Models\Modulo;
class ControleCargaHoraria
{
    // Não confunde horas ofertadas com a matriz curricular oficial.
    public static function resumo($oferta, $linhas, $regulares, $oficial): array
    {
        $prevista = $linhas->sum('carga_horaria_prevista');
        $cumprida = $linhas->sum('carga_horaria_cumprida');
        $restante = $linhas->sum(fn($d) => max(0, $d->carga_horaria_prevista - $d->carga_horaria_cumprida));
        $faltam = $regulares->filter(fn($d) => $linhas->where('disciplina_id', $d->id)->sum('carga_horaria_prevista') < $d->carga_horaria);
        $pendentes = $regulares->filter(fn($d) => $linhas->where('disciplina_id', $d->id)->sum('carga_horaria_cumprida') < $d->carga_horaria);
        $incompleto = $faltam->isNotEmpty() || $prevista < $oficial;
        $situacao = $linhas->isEmpty() ? 'Sem ofertas cadastradas' : ($incompleto ? 'Planejamento incompleto' : ($cumprida == 0 ? 'Não iniciada' : ($restante == 0 && $pendentes->isEmpty() && $oficial > 0 && $cumprida >= $oficial && $regulares->isNotEmpty() ? 'CH concluída' : 'Em andamento')));
        return compact('prevista','cumprida','restante','situacao','oficial') + ['nao_ofertada'=>max(0,$oficial-$prevista),'restante_oficial'=>max(0,$oficial-$cumprida)];
    }
    public static function oferta($oferta): array
    {
        return self::resumo($oferta, $oferta->ofertasDisciplinas, Disciplina::where('curso_id',$oferta->curso_id)->where('categoria','Regular')->get(), (int) $oferta->curso?->carga_horaria_total);
    }
}
