{{-- Barra superior, igual na tela de entrada e nas páginas internas (padrão do Portal: SPD · ED · CHC). --}}
@php
    // Endereço da tela de seleção de sistemas (Portal Gateway).
    $gwUrl = env('GATEWAY_URL', 'http://localhost:4000');
    if (str_contains($gwUrl, 'localhost:4000') && !in_array(request()->getHost(), ['localhost', '127.0.0.1'])) {
        $gwUrl = request()->getScheme() . '://gateway.' . preg_replace('/^ets\./', '', request()->getHost());
    }
@endphp
<style>
    .chc-topo { background: #12345a; border-bottom: 3px solid #f59e0b; min-height: 56px; }
    .chc-marca { display: flex; flex-direction: column; line-height: 1.2; white-space: normal; }
    .chc-nome { font-weight: 700; font-size: 1.05rem; }
    .chc-sub { font-size: .8rem; color: #c9d6e6; }
    .chc-botao { font-size: .74rem; font-weight: 600; letter-spacing: .04em; text-transform: uppercase; }
    @media (max-width: 575px) { .chc-sub { display: none; } }
</style>
<nav class="navbar navbar-dark px-3 px-md-4 chc-topo">
    <a href="{{ auth()->check() ? route('dashboard') : route('login') }}" class="navbar-brand chc-marca">
        <span class="chc-nome">Carga Horária de Cursos (CHC)</span>
        <span class="chc-sub">Análise de Cargas Horárias de Cursos • ETS/UFPB</span>
    </a>
    <div class="ms-auto d-flex flex-wrap align-items-center justify-content-end gap-2 text-white">
        <a href="{{ $gwUrl }}" class="btn btn-sm btn-outline-light chc-botao" title="Voltar à seleção de sistemas">Portal Gateway</a>
        @auth
            <a href="{{ route('ajuda') }}" class="btn btn-sm btn-outline-light chc-botao">Manual do Usuário</a>
            @if(auth()->user()->foto_perfil)
                <img src="{{ asset('storage/'.auth()->user()->foto_perfil) }}" alt="Foto do perfil" class="rounded-circle object-fit-cover ms-1" style="width:36px;height:36px">
            @endif
            <span class="small">{{ auth()->user()->name }} ({{ auth()->user()->perfil === 'admin' ? 'ADM' : 'Visitante' }})</span>
            <form method="POST" action="{{ route('logout') }}" class="m-0">@csrf<button class="btn btn-sm btn-outline-light">Sair</button></form>
        @endauth
    </div>
</nav>
