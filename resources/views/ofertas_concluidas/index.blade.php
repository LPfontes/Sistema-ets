@extends('layouts.app')
@section('title','Ofertas Concluídas')
@section('content')
<h2 class="fw-bold">Ofertas Concluídas</h2><p class="text-muted">Histórico de ofertas com carga horária integralizada.</p>
<form method="GET" class="card card-body mb-4 no-print"><div class="row g-3 align-items-end">
<div class="col-md-4"><label class="form-label">Curso</label><select name="curso_id" class="form-select"><option value="">Todos os cursos</option>@foreach($cursos as $c)<option value="{{ $c->id }}" @selected(($f['curso_id'] ?? '') == $c->id)>{{ $c->nome }}</option>@endforeach</select></div>
@foreach(['de'=>'Encerramento de','ate'=>'Encerramento até'] as $k=>$label)<div class="col-md-3"><label class="form-label">{{ $label }}</label><select name="{{ $k }}" class="form-select"><option value="">Todos</option>@foreach($periodos as $p)<option @selected(($f[$k] ?? '') === $p)>{{ $p }}</option>@endforeach</select></div>@endforeach
<div class="col-md-2"><button class="btn btn-primary">Filtrar</button> <a href="{{ route('ofertas-concluidas.index') }}">Limpar</a></div></div></form>
@if($erro)<div class="alert alert-warning">O período inicial deve ser anterior ou igual ao final.</div>@endif
<div class="card card-body"><div class="table-responsive"><table class="table table-striped align-middle"><thead class="table-light"><tr><th>Curso</th><th>Período</th><th>Alunos</th><th>CH prevista</th><th>CH cumprida</th><th>Progresso</th></tr></thead><tbody>
@forelse($linhas as $l) @php($o=$l['oferta'])<tr><td><a class="fw-semibold text-decoration-none" href="{{ route('ofertas-concluidas.show',$o) }}">{{ $o->curso->nome }}</a></td><td>{{ $o->semestre?->identificador }} a {{ $o->semestreFinal?->identificador }}</td><td>{{ $o->quantidade_alunos ?? 'Não informado' }}</td><td>{{ $l['ch']['prevista'] }}h</td><td>{{ $l['ch']['cumprida'] }}h</td><td class="text-success">{{ number_format(100*$l['ch']['cumprida']/max(1,$l['ch']['prevista']),1,',','.') }}%</td></tr>@empty<tr><td colspan="6">Nenhuma oferta concluída encontrada.</td></tr>@endforelse
</tbody></table></div></div>
@endsection