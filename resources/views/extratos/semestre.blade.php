@extends('layouts.app')
@section('title', 'Execução da Carga Horária por Semestre')
@section('content')
<div class="container-fluid">
<h2>Execução da Carga Horária por Semestre</h2>
<p class="text-muted">Horas previstas, cumpridas (registradas em aulas ou como horas anteriores) e restantes. Disciplinas sem vínculo com uma oferta de curso também são incluídas quando nenhuma oferta específica é selecionada.</p>
@if ($errors->any())<div class="alert alert-danger">{{ $errors->first() }}</div>@endif
<form method="GET" action="{{ route('extratos.semestre') }}" class="card card-body mb-4 no-print">
<div class="row g-3">
<div class="col-md-4"><label class="form-label">Curso</label><select name="curso_id" class="form-select"><option value="">Todos os cursos</option>@foreach($cursos as $curso)<option value="{{ $curso->id }}" @selected(request('curso_id') == $curso->id)>{{ $curso->nome }}</option>@endforeach</select></div>
<div class="col-md-4"><label class="form-label">Oferta de Curso</label><select name="oferta_curso_id" class="form-select"><option value="">Todas as ofertas</option>{{-- O ID permanece no value; somente o nome e o período são exibidos. --}}@foreach($ofertasCursos as $oferta)<option value="{{ $oferta->id }}" @selected(request('oferta_curso_id') == $oferta->id)>{{ $oferta->curso?->nome }} ({{ $oferta->semestre?->identificador ?? "Sem período" }}{{ $oferta->semestreFinal ? " a ".$oferta->semestreFinal->identificador : "" }})</option>@endforeach</select></div>
<div class="col-md-2"><label class="form-label">De</label><input class="form-control" name="inicio" placeholder="Início da oferta" value="{{ request('inicio') }}"></div>
<div class="col-md-2"><label class="form-label">Até</label><input class="form-control" name="fim" placeholder="Final da oferta" value="{{ request('fim') }}"></div>
</div><div class="mt-3"><button class="btn btn-primary">Filtrar</button> <a class="btn btn-outline-secondary" href="{{ route('extratos.semestre') }}">Limpar</a></div>
<small class="text-muted mt-2">Ao selecionar uma oferta, deixe os períodos vazios para consultar toda a sua duração.</small>
</form>
{{-- Organiza o resultado sem alterar os filtros ou os cálculos do controlador. --}}
@php
    $ofertaAtual = $ofertasCursos->firstWhere('id', request('oferta_curso_id'));
    $cursoAtual = $cursos->firstWhere('id', request('curso_id'));
    $mostrarCurso = !$cursoAtual && !$ofertaAtual;
    $mostrarOferta = !$ofertaAtual;
    $percentualGeral = $totais['previstas'] > 0 ? min(100, max(0, $totais['cumpridas'] / $totais['previstas'] * 100)) : 0;
    $grupos = collect($linhas)->keyBy('periodo');
    $periodos = $grupos->keys()->all();
    // Inclui os semestres sem registros no intervalo da oferta selecionada.
    $inicio = $filtros['inicio'] ?? null;
    $fim = $filtros['fim'] ?? null;
    if ($ofertaAtual && $inicio && $fim && preg_match('/^\d{4}\.[12]$/', $inicio) && preg_match('/^\d{4}\.[12]$/', $fim)) {
        [$ano, $parte] = array_map('intval', explode('.', $inicio));
        while (sprintf('%04d.%d', $ano, $parte) <= $fim) {
            $periodos[] = sprintf('%04d.%d', $ano, $parte);
            if ($parte === 1) { $parte = 2; } else { $parte = 1; $ano++; }
        }
    }
    $periodos = collect($periodos)->unique()->sort()->values();
@endphp
<style>
    .ets-extrato-metrica { font-size: 1.75rem; font-weight: 700; }
    .ets-extrato-detalhe summary { cursor: pointer; padding: 1rem; font-weight: 600; }
    @media print {
        .ets-extrato-detalhe { break-inside: auto; }
        .ets-extrato-detalhe summary { list-style: none; }
    }
</style>
<div class="mb-3">
    <h4 class="mb-1">{{ $ofertaAtual?->curso?->nome ?? $cursoAtual?->nome ?? 'Todos os cursos' }}</h4>
    @if($ofertaAtual)
        <div class="text-muted">Período da oferta: {{ $ofertaAtual->semestre?->identificador ?? 'Não informado' }} a {{ $ofertaAtual->semestreFinal?->identificador ?? 'Não informado' }}</div>
    @endif
    @if($inicio || $fim)
        <div class="text-muted">Período considerado: {{ $inicio ?? 'Sem limite inicial' }} a {{ $fim ?? 'Sem limite final' }}</div>
    @endif
</div>
{{-- Indicadores gerais das disciplinas encontradas, não da CH oficial do curso. --}}
<div class="row g-3 mb-2">
    @foreach(['previstas' => 'CH prevista', 'cumpridas' => 'CH cumprida', 'restantes' => 'CH restante'] as $chave => $rotulo)
        <div class="col-6 col-xl-3"><div class="card card-body h-100">
            <span class="text-muted">{{ $rotulo }}</span>
            <div class="ets-extrato-metrica {{ $chave === 'cumpridas' ? 'text-success' : '' }}">{{ $totais[$chave] }}h</div>
        </div></div>
    @endforeach
    <div class="col-6 col-xl-3"><div class="card card-body h-100">
        <span class="text-muted">Percentual cumprido</span>
        <div class="ets-extrato-metrica text-primary">{{ number_format($percentualGeral, 2, ',', '.') }}%</div>
        <div class="progress mt-2" role="progressbar" aria-label="Progresso geral" aria-valuenow="{{ round($percentualGeral) }}" aria-valuemin="0" aria-valuemax="100"><div class="progress-bar" style="width: {{ $percentualGeral }}%"></div></div>
    </div></div>
</div>
<p class="small text-muted mb-4">Totais das ofertas de disciplinas encontradas no filtro; não representam necessariamente a carga horária oficial do curso.</p>
<div class="card mb-4">
    <div class="card-header fw-bold">Resumo por semestre</div>
    <div class="table-responsive"><table class="table table-striped align-middle mb-0">
        <thead><tr><th>Semestre</th><th>Prevista</th><th>Cumprida</th><th>Restante</th></tr></thead>
        <tbody>
        @forelse($periodos as $periodo)
            @php($grupo = $grupos->get($periodo))
            <tr><th scope="row">{{ $periodo }}</th>
            @if($grupo)
                <td>{{ $grupo['totais']['previstas'] }}h</td><td>{{ $grupo['totais']['cumpridas'] }}h</td><td>{{ $grupo['totais']['restantes'] }}h</td>
            @else
                <td colspan="3" class="text-muted">Sem registros</td>
            @endif
            </tr>
        @empty
            <tr><td colspan="4" class="text-muted">Nenhum semestre encontrado para os filtros.</td></tr>
        @endforelse
        </tbody>
    </table></div>
</div>
<h5 class="mb-3">Detalhamento das disciplinas</h5>
@forelse($grupos as $linha)
<details class="card mb-3 ets-extrato-detalhe" @if($loop->first) open @endif>
    <summary>Detalhamento das disciplinas — {{ $linha['periodo'] }}</summary>
    <div class="table-responsive"><table class="table table-striped align-middle mb-0">
        <thead><tr><th>Disciplina</th>@if($mostrarCurso)<th>Curso</th>@endif @if($mostrarOferta)<th>Oferta</th>@endif<th>Docente</th><th>Prev.</th><th>Cump.</th><th>Rest.</th></tr></thead>
        <tbody>
        @foreach($linha['ofertas'] as $item)
            <tr><td>{{ $item->disciplina?->nome }}</td>
            @if($mostrarCurso)<td>{{ $item->disciplina?->curso?->nome }}</td>@endif
            @if($mostrarOferta)<td>@if($item->ofertaCurso){{ $item->ofertaCurso->curso?->nome }} ({{ $item->ofertaCurso->semestre?->identificador ?? 'Sem período' }}{{ $item->ofertaCurso->semestreFinal ? ' a '.$item->ofertaCurso->semestreFinal->identificador : '' }})@else Sem vínculo com uma oferta de curso @endif</td>@endif
            <td>{{ $item->docente?->nome ?? 'Não atribuído' }}</td><td>{{ $item->carga_horaria_prevista }}h</td><td>{{ $item->carga_horaria_cumprida }}h</td><td>{{ max(0, $item->carga_horaria_prevista - $item->carga_horaria_cumprida) }}h</td></tr>
        @endforeach
        </tbody>
    </table></div>
</details>
@empty
<div class="alert alert-info">Nenhuma oferta de disciplina encontrada para os filtros. Verifique os vínculos e o período consultado.</div>
@endforelse
</div>
<script>
    // Na impressão, exibe todos os detalhes e restaura o estado após imprimir.
    let detalhesFechados = [];
    window.addEventListener('beforeprint', () => {
        detalhesFechados = [...document.querySelectorAll('.ets-extrato-detalhe:not([open])')];
        detalhesFechados.forEach(d => d.open = true);
    });
    window.addEventListener('afterprint', () => detalhesFechados.forEach(d => d.open = false));
</script>
@endsection
