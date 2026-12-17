@extends('layouts.app')
@section('title', 'Manual do Usuário - CHC - ETS/UFPB')
@section('content')
<div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4">
    <div>
        <h2 class="fw-bold mb-1">Manual do Usuário</h2>
        <p class="text-muted mb-0">Carga Horária de Cursos (CHC) — ETS/UFPB</p>
    </div>
    <a href="{{ route('dashboard') }}" class="btn btn-outline-primary btn-sm">Voltar ao Dashboard</a>
</div>

<div class="alert alert-info" role="note">
    <strong>Como usar este manual:</strong> abra os grupos do menu lateral para acessar as funcionalidades.
    O administrador pode gerenciar os cadastros; o visitante tem acesso de consulta.
</div>

<div class="card card-dashboard mb-3"><div class="card-body">
    <h5 class="fw-bold">1. Acesso e perfis</h5>
    <p>Entre com seu e-mail e senha na página de login. Para encerrar a sessão, clique em <strong>Sair</strong>, no canto superior direito. O botão <strong>Portal Gateway</strong>, no topo da tela de entrada e de todas as páginas, volta à seleção de sistemas (SPD, ED e CHC).</p>
    <p class="mb-0"><strong>Administrador:</strong> gerencia os registros e os visitantes. <strong>Visitante:</strong> consulta as informações, sem permissão para cadastrar, editar ou excluir.</p>
</div></div>

<div class="card card-dashboard mb-3"><div class="card-body">
    <h5 class="fw-bold">2. Menu lateral recolhível</h5>
    <p>Clique no nome de um grupo para expandir ou recolher suas opções:</p>
    <ul class="mb-0">
        @if(auth()->user()->perfil === 'admin')
        <li><strong>Gestão Acadêmica:</strong> Cursos, Módulos, Semestres, Disciplinas e Docentes.</li>
        @endif
        <li><strong>Ofertas e Aulas:</strong> Ofertas de Cursos, Ofertas de Disciplinas, @if(auth()->user()->perfil === 'admin') Registro de Aulas e Carga Horária, @endif Ofertas Concluídas.</li>
        <li><strong>Extratos de Carga Horária:</strong> Carga Horária de Curso por Semestre, Carga Horária de Docente por Semestre, Carga Horária Curricular, Execução da Carga Horária por Semestre e Execução da Carga Horária por Docente.</li>
        <li><strong>Indicadores Acadêmicos:</strong> Relação Aluno-Docente (RAP) e Quantidade de Alunos por Docente.</li>
        @if(auth()->user()->perfil === 'admin')
        <li><strong>Administração:</strong> Visitantes e Relatório de Acesso dos Visitantes.</li>
        @endif
        <li><strong>Conta e Ajuda:</strong> @if(auth()->user()->perfil === 'admin') Meu Perfil e @endif Manual do Usuário.</li>
    </ul>
</div></div>

<div class="card card-dashboard mb-3"><div class="card-body">
    <h5 class="fw-bold">3. Novo Dashboard</h5>
    <p>O Dashboard apresenta quatro indicadores gerais: <strong>Cursos</strong>, <strong>Disciplinas</strong>, <strong>Docentes</strong> e <strong>Ofertas de Cursos</strong>. Os números são obtidos dos registros cadastrados no sistema e não mudam com os filtros de carga horária.</p>
    <p>Na parte inferior, consulte as <strong>Ofertas de Cursos Recentes</strong> e use os links <strong>Acompanhar</strong> para abrir o acompanhamento detalhado. A seção <strong>Acesso rápido</strong> contém atalhos para @if(auth()->user()->perfil === 'admin') Cursos, Ofertas de Cursos, Registro de Aulas @else Ofertas de Cursos, Ofertas de Disciplinas, Ofertas Concluídas @endif e Execução da Carga Horária por Semestre.</p>

</div></div>

<div class="card card-dashboard mb-3"><div class="card-body">
    <h5 class="fw-bold">4. Acompanhamento da Carga Horária no Dashboard</h5>
    <p>O painel <strong>Acompanhamento da Carga Horária</strong> permite selecionar <strong>Curso</strong>, <strong>Oferta do curso</strong> e <strong>Período letivo</strong>.</p>
    <ol>
        <li>Selecione um curso ou deixe <strong>Todos os cursos</strong> para uma visão geral.</li>
        <li>Selecione a oferta específica, quando quiser acompanhar uma turma/oferta determinada. O mesmo curso pode possuir mais de uma oferta.</li>
        <li>Selecione o período letivo, por exemplo <strong>2026.2</strong>, se desejar restringir o acompanhamento.</li>
        <li>Clique em <strong>Filtrar</strong> quando necessário. Os campos também aplicam os filtros ao serem alterados.</li>
        <li>Para voltar ao resumo geral, clique em <strong>Limpar filtros</strong>.</li>
    </ol>
    <p>O resultado mostra <strong>CH oficial do curso (quando selecionado), horas previstas</strong>, <strong>Horas cumpridas</strong>, <strong>Horas restantes</strong> e o <strong>percentual de progresso</strong>.</p>
    <p>Quando uma oferta específica está selecionada, aparece o botão <strong>Ver acompanhamento detalhado desta oferta</strong>.</p>
    <div class="alert alert-warning mb-0"><strong>Atenção:</strong> o resumo considera as ofertas de disciplinas vinculadas às ofertas de cursos no filtro selecionado. Disciplinas sem esse vínculo não entram no cálculo. As horas cumpridas refletem os registros de execução consolidados no sistema.</div>
</div></div>

@if(auth()->user()->perfil === 'admin')
<div class="card card-dashboard mb-3"><div class="card-body">
    <h5 class="fw-bold">5. Gestão Acadêmica: cursos e módulos</h5>
    <p>Em <strong>Cursos</strong>, o administrador cadastra e edita cursos. É possível informar a modalidade, incluindo <strong>EAD</strong>, e anexar opcionalmente o <strong>Projeto Pedagógico do Curso (PPC)</strong> em PDF, DOC ou DOCX.</p>
    <p>Para cadastrar módulos sem sobrecarregar o formulário do curso, utilize a opção <strong>Salvar e Adicionar Módulo</strong>. O curso é salvo primeiro e o sistema abre a página separada de cadastro do módulo, já associado ao curso.</p>
    <p class="mb-0">Os demais cadastros estão em <strong>Módulos</strong>, <strong>Semestres</strong>, <strong>Disciplinas</strong> e <strong>Docentes</strong>.</p>
</div></div>
@endif

<div class="card card-dashboard mb-3"><div class="card-body">
    <h5 class="fw-bold">{{ auth()->user()->perfil === 'admin' ? '6. Ofertas, aulas e carga horária' : '5. Ofertas e carga horária' }}</h5>
    <p>Em <strong>Ofertas de Cursos</strong>, consulte as ofertas por período e acesse seu acompanhamento. Em <strong>Ofertas de Disciplinas</strong>, consulte as disciplinas ofertadas e seus vínculos. @if(auth()->user()->perfil === 'admin') Informe a quantidade de alunos de cada oferta de disciplina. Nas ofertas de cursos, informe o total de alunos matriculados, considerando todas as turmas. @else Consulte as quantidades de alunos e as cargas horárias das ofertas. @endif</p>
    @if(auth()->user()->perfil === 'admin')
    <p class="mb-0">Em <strong>Registro de Aulas e Carga Horária</strong>, o administrador informa a aula realizada, sua data, tipo, conteúdo e quantidade de horas. Esses registros alimentam o acompanhamento e os extratos. O sistema impede registrar horas acima da carga prevista.</p>
    @endif
</div></div>

<div class="card card-dashboard mb-3"><div class="card-body">
    <h5 class="fw-bold">{{ auth()->user()->perfil === 'admin' ? '7.' : '6.' }} Extratos de Carga Horária</h5>
    <ul>
        <li><strong>Carga Horária de Curso por Semestre (US9):</strong> selecione curso, De e Até. Consulte a carga prevista presencial, EAD e total por semestre.</li>
        <li><strong>Carga Horária de Docente por Semestre (US10):</strong> selecione docente, De e Até. Consulte as horas previstas por tipo e semestre.</li>
        <li><strong>Carga Horária Curricular:</strong> selecione o curso para comparar a carga oficial dos módulos com a soma das disciplinas cadastradas. A diferença não representa aulas restantes.</li>
        <li><strong>Execução da Carga Horária por Semestre:</strong> selecione a oferta de curso. Sem datas informadas, o relatório considera todo o período da oferta. Consulte previsão, execução, saldo e progresso.</li>
        <li><strong>Execução da Carga Horária por Docente:</strong> consulte as horas previstas, cumpridas e restantes do docente conforme os filtros disponíveis.</li>
    </ul>
    <p>Use Imprimir / Salvar em PDF nas páginas de relatório. Na janela do navegador, escolha a impressora ou Salvar como PDF.</p>
    <p class="mb-0"><strong>Baixar relatórios:</strong> nos extratos, no acompanhamento de uma oferta de curso e no relatório de acesso dos visitantes, use <strong>Baixar PDF</strong> (para imprimir ou enviar) ou <strong>Baixar planilha (CSV)</strong> (abre no Excel). O arquivo sai com os filtros aplicados na tela; no relatório de acessos, traz todos os registros do filtro, não só a página exibida.</p>
</div></div>

@if(auth()->user()->perfil === 'admin')
<div class="card card-dashboard mb-3"><div class="card-body">
    <h5 class="fw-bold">8. Administração de visitantes</h5>
    <p>Em <strong>Administração → Visitantes</strong>, cadastre visitantes. O sistema gera uma senha inicial automaticamente; copie-a quando for apresentada e compartilhe-a de forma segura com a pessoa autorizada.</p>
    <p>Em <strong>Relatório de Acesso dos Visitantes</strong>, consulte os registros de entrada e saída dos visitantes.</p>
    <p class="mb-0">Em <strong>Conta e Ajuda → Meu Perfil</strong>, o administrador pode atualizar sua senha e sua foto de perfil.</p>
</div></div>
@endif

<div class="card card-dashboard mb-3"><div class="card-body">
    <h5 class="fw-bold">{{ auth()->user()->perfil === 'admin' ? '9.' : '7.' }} Boas práticas</h5>
    <ul class="mb-0">
        <li>Confira curso, oferta e período antes de interpretar os totais de carga horária.</li>
        @if(auth()->user()->perfil === 'admin')
        <li>Registre as aulas realizadas para manter os extratos atualizados.</li>
        @endif
        <li>Não compartilhe senhas e sempre utilize <strong>Sair</strong> ao terminar.</li>
        @if(auth()->user()->perfil === 'admin')
        <li>Antes de alterações importantes nos cadastros, confira se os dados estão corretos.</li>
        @endif
    </ul>
</div></div>
<div class="card card-dashboard mb-3"><div class="card-body">
    <h5 class="fw-bold">{{ auth()->user()->perfil === 'admin' ? '10.' : '8.' }} Indicadores Acadêmicos</h5>
    <h6>Relação Aluno-Docente (US14)</h6>
    <p>Abra Indicadores Acadêmicos → Relação Aluno-Docente (RAP). A tabela apresenta todos os cursos. A RAP divide o total de alunos das ofertas em andamento pelo número de docentes distintos vinculados às disciplinas dessas ofertas. Se faltarem quantidades de alunos ou docentes, a RAP não é calculada.</p>
    <h6>Quantidade de Alunos por Docente (US15)</h6>
    <p>Selecione o docente, os semestres De e Até e clique em Consultar. O relatório mostra o total de alunos, o número de ofertas de disciplinas e os resultados por semestre. O cálculo soma matrículas nas disciplinas; um aluno que frequenta duas disciplinas pode ser contado duas vezes. Quantidades não informadas tornam o resultado incompleto.</p>
    <p class="mb-0">Os dois relatórios estão disponíveis para consulta por administradores e visitantes e podem ser impressos ou salvos em PDF.</p>
</div></div>
<div class="card card-dashboard mb-3"><div class="card-body">
<h5 class="fw-bold">{{ auth()->user()->perfil === 'admin' ? '11.' : '9.' }} Ofertas Concluídas</h5><p>Abra Ofertas e Aulas → Ofertas Concluídas. Consulte ofertas administrativamente concluídas e com carga horária integralizada. Filtre por curso ou intervalo de encerramento e clique no nome do curso.</p><p class="mb-0">O relatório apresenta alunos matriculados, turmas, cargas horárias, módulos, disciplinas por semestre e docentes vinculados à oferta. Utilize Imprimir / Salvar em PDF. Os dados refletem os cadastros atuais, não uma cópia histórica imutável.</p></div></div>
@endsection
