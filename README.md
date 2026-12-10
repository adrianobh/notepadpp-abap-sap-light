# ABAP SAP Light para Notepad++

Realce de sintaxe (fundo branco) e autocompletar para código ABAP no Notepad++.

## Arquivos

- `ABAP_SAP_Light_UDL.xml`: linguagem definida pelo usuário.
- `ABAP SAP Light.xml`: autocompletar. Não renomear.
- `teste_realce.abap`: código para conferir a instalação.

## Instalação

1. No Notepad++: Linguagem > Linguagem definida pelo usuário > Definir sua linguagem > Importar, e escolha `ABAP_SAP_Light_UDL.xml`.
2. Com o Notepad++ fechado, copie `ABAP SAP Light.xml` para `C:\Program Files\Notepad++\autoCompletion\`.
3. Abra o Notepad++ e o `teste_realce.abap`.

## Limitações

`CALL METHOD`, `TO UPPER CASE`, `TO LOWER CASE`, `CLASS ... DEFINITION DEFERRED` e `LOCAL FRIENDS` abrem um bloco de recolhimento que não fecha.

## Crédito

Baseado em [`ABAP_by_MithunKumar.xml`](https://github.com/notepad-plus-plus/userDefinedLanguages/blob/bf92fe527fa3fa6b9ad40c9fe6ed090de79d86d7/UDLs/ABAP_by_MithunKumar.xml), de Mithun Kumar, publicado na coleção de linguagens do Notepad++.
