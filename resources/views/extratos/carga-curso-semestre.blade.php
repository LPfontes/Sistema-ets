@extends('layouts.app')
@section('title', 'Carga Horária de Curso por Semestre')
@section('content')
<h2>Carga Horária de Curso por Semestre</h2>
<p class="text-muted">Consulte a carga horária prevista por modalidade de ensino e período letivo.</p>
@if($errors->any() || $erro)
    <div class="alert alert-danger">{{ $erro ?? $errors->first() }}</div>
@endif
<form method="GET" class="card card-body mb-4 no-print">
    <div class="row g-3 align-items-end">
        <div class="col-md-5">
            <label for="curso_id" class="form-label">Curso</label>
            <select id="curso_id" name="curso_id" class="form-select" required>
                <option value="">Selecione o curso</option>
                @foreach($cursos as $c)
                    <option value="{{ $c->id }}" @selected(old('curso_id', $f['curso_id'] ?? null) == $c->id)>{{ $c->nome }}</option>
                @endforeach
            </select>
        </div>
        @foreach(['de' => 'De', 'ate' => 'Até'] as $k => $label)
            <div class="col-md-2">
                <label for="{{ $k }}" class="form-label">{{ $label }}</label>
                <select id="{{ $k }}" name="{{ $k }}" class="form-select" required>
                    <option value="">Selecione</option>
                    @foreach($periodos as $p)
                        <option value="{{ $p }}" @selected(old($k, $f[$k] ?? null) == $p)>{{ $p }}</option>
                    @endforeach
                </select>
            </div>
        @endforeach
        <div class="col-md-3"><button class="btn btn-primary w-100">Consultar</button></div>
    </div>
</form>
@if($curso && !$erro && count($linhas))
    <h5>{{ $curso->nome }}</h5>
    <p class="text-muted">Período: {{ $f['de'] }} a {{ $f['ate'] }}</p>
    <div class="row g-3 mb-4">
        @foreach(['presencial' => 'CH Presencial', 'ead' => 'CH EAD', 'total' => 'CH Total'] as $k => $label)
            <div class="col-md-4"><div class="card card-body h-100">
                <span class="text-muted">{{ $label }}</span>
                <h3 class="mb-0 {{ $k === 'ead' ? 'text-success' : 'text-primary' }}">{{ $totais[$k] }}h</h3>
            </div></div>
        @endforeach
    </div>
    <h5>Carga horária por semestre</h5>
    @if($totais['outros'] != 0)
        <div class="alert alert-warning">Existem horas com modalidade não classificada. Elas estão incluídas na CH Total.</div>
    @endif
    <div class="table-responsive">
        <table class="table table-bordered align-middle">
            <thead class="table-light"><tr><th>Semestre</th><th class="text-end">CH Presencial</th><th class="text-end">CH EAD</th>@if($totais['outros'] != 0)<th class="text-end">CH não classificada</th>@endif<th class="text-end">CH Total</th></tr></thead>
            <tbody>
                @foreach($linhas as $s => $r)
                    <tr><td>{{ $s }} @if(!$r['quantidade'])<small class="text-muted">(Sem ofertas)</small>@endif</td><td class="text-end">{{ $r['presencial'] }}h</td><td class="text-end">{{ $r['ead'] }}h</td>@if($totais['outros'] != 0)<td class="text-end">{{ $r['outros'] }}h</td>@endif<td class="text-end fw-bold">{{ $r['total'] }}h</td></tr>
                @endforeach
            </tbody>
            <tfoot class="table-light fw-bold"><tr><td>Total geral</td><td class="text-end">{{ $totais['presencial'] }}h</td><td class="text-end">{{ $totais['ead'] }}h</td>@if($totais['outros'] != 0)<td class="text-end">{{ $totais['outros'] }}h</td>@endif<td class="text-end">{{ $totais['total'] }}h</td></tr></tfoot>
        </table>
    </div>
    <p class="small text-muted">Soma das cargas horárias previstas de todas as ofertas de disciplinas do curso no intervalo selecionado. Ofertas distintas são contabilizadas separadamente.</p>
@endif
@endsection
