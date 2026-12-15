@extends('layouts.app')
@section('content')
<h2>Relação Aluno-Docente (RAP)</h2>
<p class="text-muted">Relação entre alunos matriculados e docentes distintos de cada curso, considerando ofertas em andamento.</p>
<div class="card card-dashboard"><div class="table-responsive"><table class="table table-hover mb-0"><thead class="table-light"><tr><th>Curso</th><th>Total de alunos</th><th>Total de docentes</th><th>RAP</th></tr></thead><tbody>
@forelse($linhas as $l)<tr><td>{{ $l['curso'] }}</td><td>{{ $l['alunos'] ?? 'Não informado' }}</td><td>{{ $l['docentes'] }}</td><td class="text-primary fw-bold">{{ $l['rap'] === null ? 'Não calculada' : number_format($l['rap'],2,',','.') }}</td></tr>@empty<tr><td colspan="4">Nenhum curso cadastrado.</td></tr>@endforelse
</tbody></table></div></div>
<p class="small text-muted mt-3">RAP = total de alunos / total de docentes. Sem ofertas em andamento, dados de alunos completos ou docentes vinculados, a RAP não é calculada.</p>
@endsection
