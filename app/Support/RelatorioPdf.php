<?php

namespace App\Support;

/**
 * Relatórios em PDF sem bibliotecas externas: fontes padrão do PDF (Helvetica)
 * com codificação WinAnsi, tabelas com quebra de linha e de página.
 */
class RelatorioPdf
{
    // Larguras dos caracteres 32 a 255 (milésimos do tamanho da fonte).
    private const LARGURAS = [
        'F1' => [278, 278, 355, 556, 556, 889, 667, 191, 333, 333, 389, 584, 278, 333, 278, 278, 556, 556, 556, 556, 556, 556, 556, 556, 556, 556, 278, 278, 584, 584, 584, 556, 1015, 667, 667, 722, 722, 667, 611, 778, 722, 278, 500, 667, 556, 833, 722, 778, 667, 778, 722, 667, 611, 722, 667, 944, 667, 667, 611, 278, 278, 278, 469, 556, 333, 556, 556, 500, 556, 556, 278, 556, 556, 222, 222, 500, 222, 833, 556, 556, 556, 556, 333, 500, 278, 556, 500, 722, 500, 500, 500, 334, 260, 334, 584, 761, 556, 556, 222, 556, 333, 1000, 556, 556, 333, 1000, 667, 333, 1000, 556, 611, 556, 556, 222, 222, 333, 333, 350, 556, 1000, 333, 1000, 500, 333, 944, 556, 500, 667, 278, 333, 556, 556, 556, 556, 260, 556, 333, 737, 370, 556, 584, 333, 737, 333, 400, 584, 333, 333, 333, 556, 537, 278, 333, 333, 365, 556, 834, 834, 834, 611, 667, 667, 667, 667, 667, 667, 1000, 722, 667, 667, 667, 667, 278, 278, 278, 278, 722, 722, 778, 778, 778, 778, 778, 584, 778, 722, 722, 722, 722, 667, 667, 611, 556, 556, 556, 556, 556, 556, 889, 500, 556, 556, 556, 556, 278, 278, 278, 278, 556, 556, 556, 556, 556, 556, 556, 584, 611, 556, 556, 556, 556, 500, 556, 500],
        'F2' => [278, 333, 474, 556, 556, 889, 722, 238, 333, 333, 389, 584, 278, 333, 278, 278, 556, 556, 556, 556, 556, 556, 556, 556, 556, 556, 333, 333, 584, 584, 584, 611, 975, 722, 722, 722, 722, 667, 611, 778, 722, 278, 556, 722, 611, 833, 722, 778, 667, 778, 722, 667, 611, 722, 667, 944, 667, 667, 611, 333, 278, 333, 584, 556, 333, 556, 611, 556, 611, 556, 333, 611, 611, 278, 278, 556, 278, 889, 611, 611, 611, 611, 389, 556, 333, 611, 556, 778, 556, 556, 500, 389, 280, 389, 584, 761, 556, 611, 278, 556, 500, 1000, 556, 556, 333, 1000, 667, 333, 1000, 611, 611, 611, 611, 278, 278, 500, 500, 350, 556, 1000, 333, 1000, 556, 333, 944, 611, 500, 667, 278, 333, 556, 556, 556, 556, 280, 556, 333, 737, 370, 556, 584, 333, 737, 333, 400, 584, 333, 333, 333, 611, 556, 278, 333, 333, 365, 556, 834, 834, 834, 611, 722, 722, 722, 722, 722, 722, 1000, 722, 667, 667, 667, 667, 278, 278, 278, 278, 722, 722, 778, 778, 778, 778, 778, 584, 778, 722, 722, 722, 722, 667, 667, 611, 556, 556, 556, 556, 556, 556, 889, 556, 556, 556, 556, 556, 278, 278, 278, 278, 611, 611, 611, 611, 611, 611, 611, 584, 611, 611, 611, 611, 611, 556, 611, 556],
    ];

    private const CORES = [
        'tinta' => [0.071, 0.204, 0.353],
        'grafite' => [0.29, 0.333, 0.4],
        'apagado' => [0.42, 0.45, 0.5],
        'linha' => [0.85, 0.87, 0.89],
        'linhaSuave' => [0.91, 0.92, 0.93],
        'fundo' => [0.937, 0.949, 0.961],
        'total' => [0.902, 0.918, 0.937],
    ];

    private array $paginas = [];
    private array $ops = [];
    private float $y = 0;
    private float $largura = 595.28;
    private float $altura = 841.89;
    private float $margem = 40;
    private array $modelo = [];

    /** Converte UTF-8 para os bytes WinAnsi (cp1252) usados pelas fontes padrão do PDF. */
    private static function bytes(?string $texto): string
    {
        $texto = strtr((string) $texto, ['≈' => '~', '→' => '->', "\u{00A0}" => ' ', "\u{202F}" => ' ', "\t" => ' ', "\r" => ' ', "\n" => ' ']);
        $convertido = mb_convert_encoding($texto, 'CP1252', 'UTF-8');
        return is_string($convertido) ? $convertido : '?';
    }

    private static function medir(string $bytes, string $fonte, float $tamanho): float
    {
        $soma = 0;
        $tabela = self::LARGURAS[$fonte];
        for ($i = 0, $n = strlen($bytes); $i < $n; $i++) {
            $codigo = ord($bytes[$i]);
            $soma += $tabela[$codigo - 32] ?? 556;
        }
        return $soma * $tamanho / 1000;
    }

    /** Quebra o texto em linhas que cabem na largura; palavras longas são cortadas. */
    private static function quebrar(?string $texto, string $fonte, float $tamanho, float $maximo): array
    {
        $palavras = array_values(array_filter(explode(' ', self::bytes($texto)), fn ($p) => $p !== ''));
        $linhas = [];
        $atual = '';
        foreach ($palavras as $palavra) {
            $tentativa = $atual === '' ? $palavra : "$atual $palavra";
            if (self::medir($tentativa, $fonte, $tamanho) <= $maximo) {
                $atual = $tentativa;
                continue;
            }
            if ($atual !== '') $linhas[] = $atual;
            while (self::medir($palavra, $fonte, $tamanho) > $maximo && strlen($palavra) > 1) {
                $corte = strlen($palavra) - 1;
                while ($corte > 1 && self::medir(substr($palavra, 0, $corte), $fonte, $tamanho) > $maximo) $corte--;
                $linhas[] = substr($palavra, 0, $corte);
                $palavra = substr($palavra, $corte);
            }
            $atual = $palavra;
        }
        if ($atual !== '' || $linhas === []) $linhas[] = $atual;
        return $linhas;
    }

    private static function literal(string $bytes): string
    {
        return '(' . strtr($bytes, ['\\' => '\\\\', '(' => '\\(', ')' => '\\)']) . ')';
    }

    private static function cor(array $cor, string $operador): string
    {
        return sprintf('%.3F %.3F %.3F %s', $cor[0], $cor[1], $cor[2], $operador);
    }

    private function escrever(float $x, float $y, string $bytes, string $fonte = 'F1', float $tamanho = 9, string $cor = 'tinta', bool $direita = false): void
    {
        if ($direita) $x -= self::medir($bytes, $fonte, $tamanho);
        $this->ops[] = sprintf('BT /%s %.2F Tf %s %.2F %.2F Td %s Tj ET', $fonte, $tamanho, self::cor(self::CORES[$cor], 'rg'), $x, $y, self::literal($bytes));
    }

    private function retangulo(float $x, float $y, float $l, float $a, string $cor): void
    {
        $this->ops[] = sprintf('%s %.2F %.2F %.2F %.2F re f', self::cor(self::CORES[$cor], 'rg'), $x, $y, $l, $a);
    }

    private function traco(float $x1, float $y1, float $x2, float $y2, string $cor = 'linha', float $espessura = 0.6): void
    {
        $this->ops[] = sprintf('%s %.2F w %.2F %.2F m %.2F %.2F l S', self::cor(self::CORES[$cor], 'RG'), $espessura, $x1, $y1, $x2, $y2);
    }

    private function util(): float
    {
        return $this->largura - $this->margem * 2;
    }

    private function novaPagina(bool $primeira = false): void
    {
        if ($this->paginas !== []) $this->paginas[count($this->paginas) - 1] = $this->ops;
        $this->ops = [];
        $this->paginas[] = [];
        $this->y = $this->altura - $this->margem;
        $this->retangulo(0, $this->altura - 5, $this->largura, 5, 'tinta');
        $sistema = self::bytes($this->modelo['sistema'] ?? '');
        if ($primeira) {
            $this->escrever($this->margem, $this->y - 8, $sistema, 'F2', 9.5, 'grafite');
            $this->y -= 34;
            foreach (self::quebrar($this->modelo['titulo'], 'F2', 18, $this->util()) as $linha) {
                $this->escrever($this->margem, $this->y, $linha, 'F2', 18);
                $this->y -= 22;
            }
            $this->y += 4;
            foreach ($this->modelo['info'] ?? [] as $info) {
                foreach (self::quebrar($info, 'F1', 9.5, $this->util()) as $linha) {
                    $this->escrever($this->margem, $this->y - 4, $linha, 'F1', 9.5, 'grafite');
                    $this->y -= 13.5;
                }
            }
            $resumo = $this->modelo['resumo'] ?? [];
            if ($resumo !== []) {
                $this->y -= 10;
                $porLinha = !empty($this->modelo['paisagem']) ? 5 : 4;
                $coluna = $this->util() / $porLinha;
                foreach (array_values($resumo) as $i => [$rotulo, $valor]) {
                    if ($i % $porLinha === 0 && $i > 0) $this->y -= 40;
                    $x = $this->margem + ($i % $porLinha) * $coluna;
                    $this->escrever($x, $this->y - 8, self::bytes($rotulo), 'F1', 8, 'apagado');
                    $partes = self::quebrar($valor, 'F2', 13, $coluna - 12);
                    if (count($partes) === 1) {
                        $this->escrever($x, $this->y - 26, $partes[0], 'F2', 13);
                    } else {
                        // Textos longos (como uma situação) usam fonte menor, em até duas linhas.
                        foreach (array_slice(self::quebrar($valor, 'F2', 9.5, $coluna - 12), 0, 2) as $n => $parte) {
                            $this->escrever($x, $this->y - 22 - $n * 11, $parte, 'F2', 9.5);
                        }
                    }
                }
                $this->y -= 44;
            }
            $this->y -= 6;
        } else {
            $this->escrever($this->margem, $this->y - 8, self::bytes(($this->modelo['sistema'] ?? '') . ' — ' . $this->modelo['titulo']), 'F2', 8.5, 'grafite');
            $this->y -= 24;
        }
    }

    private function geometria(array $colunas): array
    {
        $pesos = array_map(fn ($c) => $c['peso'] ?? 1, $colunas);
        $total = array_sum($pesos) ?: 1;
        $larguras = array_map(fn ($p) => $p / $total * $this->util(), $pesos);
        $inicios = [];
        $x = $this->margem;
        foreach ($larguras as $l) {
            $inicios[] = $x;
            $x += $l;
        }
        return [$larguras, $inicios];
    }

    private function cabecalhoTabela(array $colunas, array $larguras, array $inicios): void
    {
        $alturaCab = 20;
        $this->retangulo($this->margem, $this->y - $alturaCab, $this->util(), $alturaCab, 'fundo');
        foreach ($colunas as $i => $col) {
            $num = !empty($col['num']);
            $x = $num ? $inicios[$i] + $larguras[$i] - 5 : $inicios[$i] + 5;
            $this->escrever($x, $this->y - 13.2, self::quebrar($col['titulo'], 'F2', 8.2, $larguras[$i] - 10)[0], 'F2', 8.2, 'grafite', $num);
        }
        $this->traco($this->margem, $this->y - $alturaCab, $this->margem + $this->util(), $this->y - $alturaCab);
        $this->y -= $alturaCab;
    }

    private function linhaTabela(array $valores, array $colunas, array $larguras, array $inicios, bool $total, callable $repetirCabecalho): void
    {
        $fonte = $total ? 'F2' : 'F1';
        $tamanho = 8.8;
        $entrelinha = 11.2;
        $pad = 5;
        $celulas = [];
        foreach ($colunas as $i => $col) {
            $celulas[$i] = self::quebrar((string) ($valores[$i] ?? ''), $fonte, $tamanho, $larguras[$i] - $pad * 2);
        }
        $linhas = max(array_map('count', $celulas));
        $alturaLinha = $linhas * $entrelinha + $pad * 2;
        if ($this->y - $alturaLinha < 52) {
            $this->novaPagina();
            $repetirCabecalho();
        }
        if ($total) $this->retangulo($this->margem, $this->y - $alturaLinha, $this->util(), $alturaLinha, 'total');
        foreach ($celulas as $i => $partes) {
            $num = !empty($colunas[$i]['num']);
            foreach ($partes as $n => $parte) {
                $x = $num ? $inicios[$i] + $larguras[$i] - $pad : $inicios[$i] + $pad;
                $this->escrever($x, $this->y - $pad - 8.4 - $n * $entrelinha, $parte, $fonte, $tamanho, 'tinta', $num);
            }
        }
        $this->y -= $alturaLinha;
        $this->traco($this->margem, $this->y, $this->margem + $this->util(), $this->y, 'linhaSuave', 0.5);
    }

    /**
     * Gera o PDF.
     * $modelo = [sistema, titulo, info => [linhas], resumo => [[rótulo, valor]], paisagem,
     *            secoes => [[titulo, subtitulo, colunas => [[titulo, peso, num]], linhas => [[...]], total => [...], vazio]],
     *            geradoEm]
     */
    public static function gerar(array $modelo): string
    {
        $pdf = new self();
        return $pdf->montar($modelo);
    }

    private function montar(array $modelo): string
    {
        $this->modelo = $modelo;
        if (!empty($modelo['paisagem'])) [$this->largura, $this->altura] = [841.89, 595.28];
        $this->novaPagina(true);

        foreach ($modelo['secoes'] ?? [] as $secao) {
            $colunas = $secao['colunas'];
            [$larguras, $inicios] = $this->geometria($colunas);
            $temTitulo = !empty($secao['titulo']);
            $alturaTitulo = $temTitulo ? 22 + (!empty($secao['subtitulo']) ? 12 : 0) : 0;
            if ($this->y - $alturaTitulo - 20 - 22 < 52) $this->novaPagina();
            if ($temTitulo) {
                $this->y -= 10;
                $this->escrever($this->margem, $this->y - 9, self::quebrar($secao['titulo'], 'F2', 11.5, $this->util())[0], 'F2', 11.5);
                $this->y -= 16;
                if (!empty($secao['subtitulo'])) {
                    $this->escrever($this->margem, $this->y - 6, self::quebrar($secao['subtitulo'], 'F1', 8.6, $this->util())[0], 'F1', 8.6, 'grafite');
                    $this->y -= 13;
                }
                $this->y -= 4;
            }
            $repetir = fn () => $this->cabecalhoTabela($colunas, $larguras, $inicios);
            $repetir();
            if (empty($secao['linhas'])) {
                $vazio = self::bytes($secao['vazio'] ?? 'Nenhum registro');
                $this->escrever($this->margem + 5, $this->y - 16, $vazio, 'F1', 9, 'apagado');
                $this->y -= 24;
            }
            foreach ($secao['linhas'] ?? [] as $linha) {
                $this->linhaTabela($linha, $colunas, $larguras, $inicios, false, $repetir);
            }
            if (!empty($secao['total'])) {
                $this->linhaTabela($secao['total'], $colunas, $larguras, $inicios, true, $repetir);
            }
            $this->y -= 10;
        }
        $this->paginas[count($this->paginas) - 1] = $this->ops;

        $total = count($this->paginas);
        $gerado = self::bytes($modelo['geradoEm'] ?? '');
        foreach ($this->paginas as $i => $ops) {
            $this->ops = $ops;
            $this->traco($this->margem, 36, $this->margem + $this->util(), 36, 'linha', 0.5);
            $this->escrever($this->margem, 24, $gerado, 'F1', 7.8, 'apagado');
            $this->escrever($this->margem + $this->util(), 24, self::bytes('Página ' . ($i + 1) . " de $total"), 'F1', 7.8, 'apagado', true);
            $this->paginas[$i] = $this->ops;
        }

        // Montagem do arquivo: catálogo, árvore de páginas, fontes padrão e um fluxo por página.
        $objetos = [];
        $catalogo = 1; $arvore = 2; $f1 = 3; $f2 = 4; $info = 5;
        $objetos[$f1] = '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /Encoding /WinAnsiEncoding >>';
        $objetos[$f2] = '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold /Encoding /WinAnsiEncoding >>';
        $objetos[$info] = '<< /Title ' . self::literal(self::bytes($modelo['titulo'])) . ' /Producer ' . self::literal(self::bytes($modelo['sistema'] ?? '')) . ' >>';
        $proximo = 6;
        $filhos = [];
        foreach ($this->paginas as $ops) {
            $conteudo = implode("\n", $ops);
            $fluxo = $proximo++;
            $objetos[$fluxo] = '<< /Length ' . strlen($conteudo) . " >>\nstream\n$conteudo\nendstream";
            $pagina = $proximo++;
            $objetos[$pagina] = sprintf('<< /Type /Page /Parent %d 0 R /MediaBox [0 0 %.2F %.2F] /Resources << /Font << /F1 %d 0 R /F2 %d 0 R >> >> /Contents %d 0 R >>', $arvore, $this->largura, $this->altura, $f1, $f2, $fluxo);
            $filhos[] = "$pagina 0 R";
        }
        $objetos[$arvore] = '<< /Type /Pages /Kids [' . implode(' ', $filhos) . '] /Count ' . count($filhos) . ' >>';
        $objetos[$catalogo] = "<< /Type /Catalog /Pages $arvore 0 R >>";
        ksort($objetos);

        $saida = "%PDF-1.4\n%\xE2\xE3\xCF\xD3\n";
        $posicoes = [];
        foreach ($objetos as $numero => $corpo) {
            $posicoes[$numero] = strlen($saida);
            $saida .= "$numero 0 obj\n$corpo\nendobj\n";
        }
        $xref = strlen($saida);
        $saida .= 'xref' . "\n0 " . (count($objetos) + 1) . "\n0000000000 65535 f \n";
        foreach ($posicoes as $posicao) $saida .= sprintf("%010d 00000 n \n", $posicao);
        $saida .= 'trailer' . "\n<< /Size " . (count($objetos) + 1) . " /Root $catalogo 0 R /Info $info 0 R >>\nstartxref\n$xref\n%%EOF\n";
        return $saida;
    }
}
