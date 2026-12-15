<?php
namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class PrepararDemonstracao extends Command
{
    protected $signature = 'ets:demonstracao';
    protected $description = 'Substitui os cadastros acadêmicos por dados fictícios de demonstração';

    public function handle(): int
    {
        // Proteção: executar somente em banco separado de demonstração.
        $banco = DB::connection()->getDatabaseName();
        if (!app()->environment('local') || $banco !== 'sistema_ets_demo') {
            $this->error('Use APP_ENV=local e o banco separado sistema_ets_demo.');
            return self::FAILURE;
        }
        if (!Schema::hasColumn('oferta_cursos', 'quantidade_alunos') || !Schema::hasColumn('oferta_disciplinas', 'quantidade_alunos')) {
            $this->error('Execute artisan migrate antes de continuar.');
            return self::FAILURE;
        }
        if ($this->ask('Os dados acadêmicos de '.$banco.' serão apagados. Digite DEMO para confirmar') !== 'DEMO') return self::FAILURE;
        DB::transaction(function () {
            // Exclusão na ordem das dependências; usuários e senhas são preservados.
            foreach (['registros_aulas','oferta_disciplinas','oferta_cursos','disciplinas','modulos','cursos','docentes','semestres'] as $t) DB::table($t)->delete();
            $insert = fn($t,$v) => DB::table($t)->insertGetId($v + ['created_at'=>now(),'updated_at'=>now()]);
            $periodos = [];
            foreach (['2026.2','2027.1','2027.2','2028.1'] as $p) $periodos[$p] = $insert('semestres',['identificador'=>$p]);
            $planos = [
                ['Técnico em Enfermagem',120,8,['Fundamentos de Enfermagem','Anatomia e Fisiologia','Biossegurança','Ética Profissional','Saúde Coletiva','Enfermagem Clínica','Urgência e Emergência','Estágio Supervisionado']],
                ['Técnico em Saúde Bucal',60,5,['Anatomia Dental','Biossegurança Odontológica','Saúde Bucal Coletiva','Materiais Dentários','Prática Odontológica']],
                ['Técnico em Cuidados de Idosos',90,6,['Gerontologia','Cuidados Básicos','Nutrição do Idoso','Ética e Cidadania','Primeiros Socorros','Práticas de Cuidado']],
                ['Técnico em Análises Clínicas',80,5,['Biossegurança Laboratorial','Hematologia','Microbiologia','Bioquímica Clínica','Práticas Laboratoriais']],
            ];
            $nomes = ['Mariana Costa','Rafael Almeida','Camila Ribeiro','Daniel Martins','Helena Souza','Lucas Ferreira','Patrícia Gomes','André Lima'];
            $professores=[];
            foreach ($nomes as $i=>$nome) $professores[]=$insert('docentes',['nome'=>$nome.' (Demo)','colegiado'=>'Saúde – Demonstração','siape'=>'DEMO'.str_pad((string)($i+1),4,'0',STR_PAD_LEFT)]);
            foreach ($planos as $i=>[$nome,$alunos,$nd,$disciplinas]) {
                // Quatro módulos; a soma curricular coincide com as horas ofertadas.
                $ch = $nd*80*4;
                $curso=$insert('cursos',['nome'=>$nome,'codigo_estrutura'=>'DEMO-'.($i+1),'turno'=>'Integral','periodo_vigencia'=>'2026.2','ativo'=>true,'prazo_minimo'=>4,'prazo_maximo'=>8,'carga_horaria_total'=>$ch,'quantidade_modulos'=>4,'tipo_curso'=>'Presencial']);
                $oferta=$insert('oferta_cursos',['curso_id'=>$curso,'semestre_id'=>$periodos['2026.2'],'semestre_fim_id'=>$periodos['2028.1'],'quantidade_turmas'=>(int)ceil($alunos/30),'quantidade_alunos'=>$alunos,'situacao'=>'Em andamento','observacao'=>'Dados fictícios para apresentação.']);
                foreach (array_keys($periodos) as $m=>$p) {
                    $modulo=$insert('modulos',['curso_id'=>$curso,'nome'=>'Módulo '.($m+1),'carga_horaria'=>$nd*80,'periodo_oferta'=>$m+1]);
                    foreach ($disciplinas as $j=>$disciplina) {
                        $d=$insert('disciplinas',['nome'=>$disciplina.' – '.($m+1),'carga_horaria'=>80,'tipo'=>$j===1?'EAD':'Presencial','curso_id'=>$curso,'modulo_id'=>$modulo,'categoria'=>'Regular']);
                        $cumprida=$m===0?($j===0?80:($j===1?40:($j===2?16:0))):0;
                        $od=$insert('oferta_disciplinas',['disciplina_id'=>$d,'semestre_id'=>$periodos[$p],'docente_id'=>$professores[($j+$i)%8],'oferta_curso_id'=>$oferta,'carga_horaria_prevista'=>80,'carga_horaria_cumprida'=>$cumprida,'horas_legadas'=>0,'quantidade_alunos'=>$alunos]);
                        for ($h=0;$h<$cumprida/4;$h++) $insert('registros_aulas',['oferta_disciplina_id'=>$od,'data_aula'=>sprintf('2026-09-%02d',$h+1),'horas_realizadas'=>4,'tipo_atividade'=>$j===0?'Prática':'Teórica','conteudo_ministrado'=>'Atividade demonstrativa: '.$disciplina]);
                    }
                }
            }
        });
        $this->info('Demonstração criada: 4 cursos, 8 docentes, 16 módulos, 96 disciplinas e ofertas de disciplinas.');
        return self::SUCCESS;
    }
}
