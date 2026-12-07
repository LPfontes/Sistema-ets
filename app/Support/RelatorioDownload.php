<?php

namespace App\Support;

use Illuminate\Http\Request;
use Illuminate\Http\Response;

/**
 * US13: download dos relatórios em PDF ou planilha (CSV).
 * Os controllers montam o mesmo conteúdo da tela, com os filtros aplicados,
 * e este helper entrega o arquivo no formato pedido (?formato=pdf ou ?formato=csv).
 */
class RelatorioDownload
{
    public const SISTEMA = 'CHC · Carga Horária de Cursos — ETS/UFPB';

    /** Formato pedido na URL, ou null para exibir a página normalmente. */
    public static function formato(Request $request): ?string
    {
        $formato = $request->query('formato');
        return in_array($formato, ['pdf', 'csv'], true) ? $formato : null;
    }

    /** Horas no padrão brasileiro, sem casas decimais desnecessárias: 60h, 37,5h. */
    public static function horas($valor): string
    {
        $numero = (float) $valor;
        $texto = number_format($numero, 2, ',', '.');
        return rtrim(rtrim($texto, '0'), ',') . 'h';
    }

    public static function percentual(float $valor): string
    {
        return number_format($valor, 2, ',', '.') . '%';
    }

    public static function responder(array $modelo, string $formato, string $arquivo): Response
    {
        $agora = now()->setTimezone('America/Fortaleza');
        $modelo['sistema'] = self::SISTEMA;
        $modelo['geradoEm'] = 'Gerado em ' . $agora->format('d/m/Y') . ' às ' . $agora->format('H:i') . ' por ' . (auth()->user()?->name ?? '');
        $nome = $arquivo . '-chc-' . $agora->format('Y-m-d') . '.' . $formato;

        if ($formato === 'pdf') {
            return response(RelatorioPdf::gerar($modelo), 200, [
                'Content-Type' => 'application/pdf',
                'Content-Disposition' => 'attachment; filename="' . $nome . '"',
            ]);
        }

        return response(self::csv($modelo), 200, [
            'Content-Type' => 'text/csv; charset=UTF-8',
            'Content-Disposition' => 'attachment; filename="' . $nome . '"',
        ]);
    }

    /** Planilha com ";" e BOM UTF-8, para abrir direto no Excel em português. */
    private static function csv(array $modelo): string
    {
        $linhas = [[$modelo['titulo']]];
        foreach ($modelo['info'] ?? [] as $info) $linhas[] = [$info];
        foreach ($modelo['resumo'] ?? [] as [$rotulo, $valor]) $linhas[] = ["$rotulo: $valor"];
        foreach ($modelo['secoes'] ?? [] as $secao) {
            $linhas[] = [];
            if (!empty($secao['titulo'])) $linhas[] = [trim($secao['titulo'] . (empty($secao['subtitulo']) ? '' : ' — ' . $secao['subtitulo']))];
            $linhas[] = array_map(fn ($coluna) => $coluna['titulo'], $secao['colunas']);
            if (empty($secao['linhas'])) $linhas[] = [$secao['vazio'] ?? 'Nenhum registro'];
            foreach ($secao['linhas'] ?? [] as $linha) $linhas[] = $linha;
            if (!empty($secao['total'])) $linhas[] = $secao['total'];
        }
        $celula = fn ($valor) => '"' . str_replace('"', '""', (string) $valor) . '"';
        return "\xEF\xBB\xBF" . implode("\r\n", array_map(fn ($linha) => implode(';', array_map($celula, $linha)), $linhas)) . "\r\n";
    }
}
