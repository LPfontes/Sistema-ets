@extends('layouts.app')
@section('title', 'Carga Horária Curricular')
@section('content')
<h2>Carga Horária Curricular</h2>
<p class="text-muted">Compare a carga horária dos módulos com a das disciplinas cadastradas por semestre curricular.</p>
<h5 class="mt-4">{{ $curso->nome }}</h5>
{{-- Os totais usam os mesmos dados da análise original. --}}
<div class="row g-3 mb-4">
    @foreach(['carga_horaria_oficial' => 'CH oficial dos módulos', 'carga_horaria_disciplinas' => 'CH das disciplinas', 'diferenca' => 'Diferença curricular'] as $campo => $rotulo)
        <div class="col-md-4"><div class="card card-body h-100">
            <span class="text-muted">{{ $rotulo }}</span>
            <h3 class="mb-0 {{ $campo === 'diferenca' && $analise->sum($campo) != 0 ? 'text-warning' : 'text-primary' }}">{{ $analise->sum($campo) }}h</h3>
        </div></div>
    @endforeach
</div>
<h5>Resumo por semestre curricular</h5>
<div class="card card-body mb-3">
    <div class="table-responsive">
        <table class="table table-bordered align-middle mb-0">
            <thead class="table-light"><tr><th>Semestre</th><th class="text-end">Módulos</th><th class="text-end">Disciplinas</th><th class="text-end">CH oficial dos módulos</th><th class="text-end">CH das disciplinas</th><th class="text-end">Diferença</th></tr></thead>
            <tbody>
                @forelse($analise as $dados)
                    <tr><td>{{ $dados['periodo'] }}º semestre</td><td class="text-end">{{ $dados['quantidade_modulos'] }}</td><td class="text-end">{{ $dados['quantidade_disciplinas'] }}</td><td class="text-end">{{ $dados['carga_horaria_oficial'] }}h</td><td class="text-end">{{ $dados['carga_horaria_disciplinas'] }}h</td><td class="text-end fw-semibold">{{ $dados['diferenca'] }}h</td></tr>
                @empty
                    <tr><td colspan="6" class="text-center text-muted">Nenhum módulo cadastrado para este curso.</td></tr>
                @endforelse
            </tbody>
            <tfoot class="table-light fw-bold"><tr><td>Total geral</td><td class="text-end">{{ $analise->sum('quantidade_modulos') }}</td><td class="text-end">{{ $analise->sum('quantidade_disciplinas') }}</td><td class="text-end">{{ $analise->sum('carga_horaria_oficial') }}h</td><td class="text-end">{{ $analise->sum('carga_horaria_disciplinas') }}h</td><td class="text-end">{{ $analise->sum('diferenca') }}h</td></tr></tfoot>
        </table>
    </div>
</div>
<p class="small text-muted">A diferença compara a carga horária oficial dos módulos com a carga horária das disciplinas cadastradas. Não representa horas de aulas restantes.</p>
<a href="{{ route('extratos.curso') }}" class="btn btn-outline-primary no-print">← Escolher outro curso</a>
@endsection
