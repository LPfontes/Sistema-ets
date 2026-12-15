<?php
namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;

class DiversificarDadosAcademicos extends Command
{
    protected $signature = 'ets:diversificar-dados';
    protected $description = 'Diversifica os dados simulados sem excluir registros';

    public function handle(): int
    {
        if (!app()->environment('local') || DB::connection()->getDatabaseName() !== 'sistema_ets_demo') {
            $this->error('Execute somente no banco sistema_ets_demo em ambiente local.');
            return self::FAILURE;
        }
        try {
            DB::transaction(function () {
                // Preservar IDs, vínculos, cargas horárias e ofertas concluídas.
                $planos = [
                    ['Técnico em Enfermagem','TEC-ENF-001','Matutino','Presencial',true],
                    ['Técnico em Saúde Bucal','TEC-SBU-002','Vespertino','Presencial',true],
                    ['Técnico em Cuidados de Idosos','TEC-CID-003','Noturno','Hibrido',true],
                    ['Técnico em Análises Clínicas','TEC-ACL-004','Integral','Presencial',true],
                ];
                foreach ($planos as $i=>[$nome,$codigo,$turno,$tipo,$ativo]) {
                    $curso=DB::table('cursos')->where('nome',$nome)->whereIn('codigo_estrutura',['DEMO-'.($i+1),$codigo])->first();
                    if (!$curso) throw new \RuntimeException('Curso esperado não encontrado: '.$nome);
                    DB::table('cursos')->where('id',$curso->id)->update(['codigo_estrutura'=>$codigo,'turno'=>$turno,'tipo_curso'=>$tipo,'ativo'=>$ativo,'updated_at'=>now()]);
                }
                // Cursos adicionais sem oferta ativa: exemplos de modalidade e situação.
                foreach ([['TEC-GSA-005','Técnico em Gerência em Saúde','Noturno','EAD',true],['TEC-REG-006','Técnico em Registros e Informações em Saúde','Vespertino','Hibrido',false]] as [$codigo,$nome,$turno,$tipo,$ativo]) {
                    if (!DB::table('cursos')->where('codigo_estrutura',$codigo)->exists()) {
                        DB::table('cursos')->insert(['codigo_estrutura'=>$codigo,'nome'=>$nome,'turno'=>$turno,'tipo_curso'=>$tipo,'ativo'=>$ativo,'periodo_vigencia'=>'2027.1','prazo_minimo'=>4,'prazo_maximo'=>8,'carga_horaria_total'=>1200,'quantidade_modulos'=>4,'created_at'=>now(),'updated_at'=>now()]);
                    }
                }
                $colegiados=['Enfermagem','Saúde Bucal','Saúde Coletiva','Análises Clínicas'];
                foreach (DB::table('docentes')->where('siape','like','DEMO%')->get() as $d) {
                    $n=(int)substr($d->siape,4);
                    DB::table('docentes')->where('id',$d->id)->update(['nome'=>str_replace(' (Demo)','',$d->nome),'siape'=>'FIC-'.str_pad((string)$n,5,'0',STR_PAD_LEFT),'colegiado'=>$colegiados[($n-1)%4],'updated_at'=>now()]);
                }
                DB::table('oferta_cursos')->where('observacao','Dados fictícios para apresentação.')->update(['observacao'=>'Turmas organizadas conforme o planejamento acadêmico.']);
                DB::table('oferta_cursos')->where('observacao','Oferta histórica fictícia para demonstração.')->update(['observacao'=>'Oferta histórica com carga horária integralizada.']);
                // Oferta planejada futura, sem registros de aulas.
                $curso=DB::table('cursos')->where('codigo_estrutura','TEC-GSA-005')->first();
                $periodos=[];
                foreach (['2027.1','2027.2','2028.1','2028.2'] as $p) {
                    $periodos[$p]=DB::table('semestres')->where('identificador',$p)->value('id') ?? DB::table('semestres')->insertGetId(['identificador'=>$p,'created_at'=>now(),'updated_at'=>now()]);
                }
                if (!DB::table('oferta_cursos')->where('curso_id',$curso->id)->exists()) DB::table('oferta_cursos')->insert(['curso_id'=>$curso->id,'semestre_id'=>$periodos['2027.1'],'semestre_fim_id'=>$periodos['2028.2'],'quantidade_turmas'=>1,'quantidade_alunos'=>30,'situacao'=>'Planejada','observacao'=>'Previsão de abertura de turma.','created_at'=>now(),'updated_at'=>now()]);
                // Disciplina complementar independente, sem alterar a matriz obrigatória.
                $cid=DB::table('cursos')->where('codigo_estrutura','TEC-ENF-001')->value('id');
                if (!DB::table('disciplinas')->where('curso_id',$cid)->where('nome','Comunicação em Saúde')->exists()) DB::table('disciplinas')->insert(['nome'=>'Comunicação em Saúde','curso_id'=>$cid,'modulo_id'=>null,'categoria'=>'Complementar','tipo'=>'EAD','carga_horaria'=>40,'created_at'=>now(),'updated_at'=>now()]);
                foreach (DB::table('registros_aulas')->where('conteudo_ministrado','like','Atividade demonstrativa:%')->orWhere('conteudo_ministrado','like','Aula de demonstração%')->get() as $a) {
                    $nome=DB::table('oferta_disciplinas as od')->join('disciplinas as d','d.id','=','od.disciplina_id')->where('od.id',$a->oferta_disciplina_id)->value('d.nome');
                    DB::table('registros_aulas')->where('id',$a->id)->update(['conteudo_ministrado'=>'Estudo orientado e atividades de aprendizagem: '.$nome,'updated_at'=>now()]);
                }
            });
            $this->info('Dados acadêmicos diversificados. Registros e vínculos preservados.');
            return self::SUCCESS;
        } catch (\Throwable $e) {
            $this->error($e->getMessage());
            return self::FAILURE;
        }
    }
}
