* TESTE 1: comentario na coluna 1 (cinza italico)
DATA lv_if TYPE i.            " TESTE 2: comentario no fim da linha
DATA lv_document TYPE string.
lv_if = 2 * 3.
MODIFY ztabela FROM ls_linha. " TESTE 3: MODIFY, lv_if e lv_document nao podem abrir bloco

IF lv_if > 0.                 " TESTE 4: deve abrir bloco
  lv_document = 'texto com " aspas'.
ELSE.
  CLEAR lv_document.
ENDIF.                        " TESTE 5: deve fechar mesmo com o ponto colado

LOOP AT lt_dados ASSIGNING <fs_dados>.
  CASE <fs_dados>-tipo.
    WHEN 'A'.
      DO 2 TIMES.
        CONTINUE.
      ENDDO.
    WHEN OTHERS.
  ENDCASE.
ENDLOOP.

TRY.
    ls_linha-data = sy-datum.
  CATCH cx_root.
ENDTRY.

CALL FUNCTION 'Z_TESTE'.      " TESTE 6: nao pode abrir bloco
IF <fs_dados> IS ASSIGNED.
  lv_document = |Total: { lv_if }|.
ENDIF.

" TESTE 7: CLASS deve recolher ate o ENDCLASS
CLASS lcl_teste DEFINITION.
  PUBLIC SECTION.
    METHODS executar.
ENDCLASS.

CLASS lcl_teste IMPLEMENTATION.
  METHOD executar.
    " TESTE 8: componentes com % em cor propria, como o sy-subrc
    ls_failed-%tky = ls_entity-%tky.
    ls_reported-%msg = lo_msg.
    MODIFY ENTITIES OF zi_teste ENTITY raiz CREATE AUTO FILL CID WITH lt_create.
    SET LOCKS ENTITY zi_teste FROM lt_chaves.
    IF sy-subrc <> 0.
      RETURN.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
