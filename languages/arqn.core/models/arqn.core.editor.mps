<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:14b59916-7546-489c-8cd9-19fc809d4ffe(arqn.core.editor)">
  <persistence version="9" />
  <languages>
    <use id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor" version="15" />
    <use id="aee9cad2-acd4-4608-aef2-0004f6a1cdbd" name="jetbrains.mps.lang.actions" version="4" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <devkit ref="fbc25dd2-5da4-483a-8b19-70928e1b62d7(jetbrains.mps.devkit.general-purpose)" />
  </languages>
  <imports>
    <import index="rih5" ref="r:51fbdd66-3e6e-4b27-b9df-8cf503f095fd(arqn.core.structure)" />
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" />
    <import index="82uw" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util.function(JDK/)" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
    <import index="33ny" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util(JDK/)" />
    <import index="dxuu" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:javax.swing(JDK/)" />
  </imports>
  <registry>
    <language id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor">
      <concept id="1071666914219" name="jetbrains.mps.lang.editor.structure.ConceptEditorDeclaration" flags="ig" index="24kQdi">
        <child id="1078153129734" name="inspectedCellModel" index="6VMZX" />
      </concept>
      <concept id="1140524381322" name="jetbrains.mps.lang.editor.structure.CellModel_ListWithRole" flags="ng" index="2czfm3">
        <property id="1140524450557" name="separatorText" index="2czwfO" />
        <child id="1140524464360" name="cellLayout" index="2czzBx" />
        <child id="1140524464359" name="emptyCellModel" index="2czzBI" />
      </concept>
      <concept id="1106270549637" name="jetbrains.mps.lang.editor.structure.CellLayout_Horizontal" flags="nn" index="2iRfu4" />
      <concept id="1106270571710" name="jetbrains.mps.lang.editor.structure.CellLayout_Vertical" flags="nn" index="2iRkQZ" />
      <concept id="1237303669825" name="jetbrains.mps.lang.editor.structure.CellLayout_Indent" flags="nn" index="l2Vlx" />
      <concept id="1237307900041" name="jetbrains.mps.lang.editor.structure.IndentLayoutIndentStyleClassItem" flags="ln" index="lj46D" />
      <concept id="1237375020029" name="jetbrains.mps.lang.editor.structure.IndentLayoutNewLineChildrenStyleClassItem" flags="ln" index="pj6Ft" />
      <concept id="1142886221719" name="jetbrains.mps.lang.editor.structure.QueryFunction_NodeCondition" flags="in" index="pkWqt" />
      <concept id="1142886811589" name="jetbrains.mps.lang.editor.structure.ConceptFunctionParameter_node" flags="nn" index="pncrf" />
      <concept id="1237385578942" name="jetbrains.mps.lang.editor.structure.IndentLayoutOnNewLineStyleClassItem" flags="ln" index="pVoyu" />
      <concept id="1080736578640" name="jetbrains.mps.lang.editor.structure.BaseEditorComponent" flags="ig" index="2wURMF">
        <child id="1080736633877" name="cellModel" index="2wV5jI" />
      </concept>
      <concept id="1239814640496" name="jetbrains.mps.lang.editor.structure.CellLayout_VerticalGrid" flags="nn" index="2EHx9g" />
      <concept id="1078938745671" name="jetbrains.mps.lang.editor.structure.EditorComponentDeclaration" flags="ig" index="PKFIW" />
      <concept id="1078939183254" name="jetbrains.mps.lang.editor.structure.CellModel_Component" flags="sg" stub="3162947552742194261" index="PMmxH">
        <reference id="1078939183255" name="editorComponent" index="PMmxG" />
      </concept>
      <concept id="1186403694788" name="jetbrains.mps.lang.editor.structure.ColorStyleClassItem" flags="ln" index="VaVBg">
        <property id="1186403713874" name="color" index="Vb096" />
      </concept>
      <concept id="1186403751766" name="jetbrains.mps.lang.editor.structure.FontStyleStyleClassItem" flags="ln" index="Vb9p2">
        <property id="1186403771423" name="style" index="Vbekb" />
      </concept>
      <concept id="1186404549998" name="jetbrains.mps.lang.editor.structure.ForegroundColorStyleClassItem" flags="ln" index="VechU" />
      <concept id="1186414536763" name="jetbrains.mps.lang.editor.structure.BooleanStyleSheetItem" flags="ln" index="VOi$J">
        <property id="1186414551515" name="flag" index="VOm3f" />
      </concept>
      <concept id="1186414860679" name="jetbrains.mps.lang.editor.structure.EditableStyleClassItem" flags="ln" index="VPxyj" />
      <concept id="1186414928363" name="jetbrains.mps.lang.editor.structure.SelectableStyleSheetItem" flags="ln" index="VPM3Z" />
      <concept id="1103016434866" name="jetbrains.mps.lang.editor.structure.CellModel_JComponent" flags="sg" stub="8104358048506731196" index="3gTLQM">
        <child id="1176475119347" name="componentProvider" index="3FoqZy" />
      </concept>
      <concept id="1088013125922" name="jetbrains.mps.lang.editor.structure.CellModel_RefCell" flags="sg" stub="730538219795941030" index="1iCGBv">
        <child id="1088186146602" name="editorComponent" index="1sWHZn" />
      </concept>
      <concept id="1088185857835" name="jetbrains.mps.lang.editor.structure.InlineEditorComponent" flags="ig" index="1sVBvm" />
      <concept id="1139848536355" name="jetbrains.mps.lang.editor.structure.CellModel_WithRole" flags="ng" index="1$h60E">
        <property id="1214560368769" name="emptyNoTargetText" index="39s7Ar" />
        <property id="1139852716018" name="noTargetText" index="1$x2rV" />
        <property id="1140017977771" name="readOnly" index="1Intyy" />
        <property id="1140114345053" name="allowEmptyText" index="1O74Pk" />
        <reference id="1140103550593" name="relationDeclaration" index="1NtTu8" />
      </concept>
      <concept id="1073389214265" name="jetbrains.mps.lang.editor.structure.EditorCellModel" flags="ng" index="3EYTF0">
        <child id="1142887637401" name="renderingCondition" index="pqm2j" />
      </concept>
      <concept id="1073389446423" name="jetbrains.mps.lang.editor.structure.CellModel_Collection" flags="sn" stub="3013115976261988961" index="3EZMnI">
        <child id="1106270802874" name="cellLayout" index="2iSdaV" />
        <child id="1073389446424" name="childCellModel" index="3EZMnx" />
      </concept>
      <concept id="1073389577006" name="jetbrains.mps.lang.editor.structure.CellModel_Constant" flags="sn" stub="3610246225209162225" index="3F0ifn">
        <property id="1082639509531" name="nullText" index="ilYzB" />
        <property id="1073389577007" name="text" index="3F0ifm" />
      </concept>
      <concept id="1073389658414" name="jetbrains.mps.lang.editor.structure.CellModel_Property" flags="sg" stub="730538219796134133" index="3F0A7n" />
      <concept id="1219418625346" name="jetbrains.mps.lang.editor.structure.IStyleContainer" flags="ngI" index="3F0Thp">
        <child id="1219418656006" name="styleItem" index="3F10Kt" />
      </concept>
      <concept id="1073389882823" name="jetbrains.mps.lang.editor.structure.CellModel_RefNode" flags="sg" stub="730538219795960754" index="3F1sOY" />
      <concept id="1073390211982" name="jetbrains.mps.lang.editor.structure.CellModel_RefNodeList" flags="sg" stub="2794558372793454595" index="3F2HdR" />
      <concept id="1176474535556" name="jetbrains.mps.lang.editor.structure.QueryFunction_JComponent" flags="in" index="3Fmcul" />
      <concept id="1225898583838" name="jetbrains.mps.lang.editor.structure.ReadOnlyModelAccessor" flags="ng" index="1HfYo3">
        <child id="1225898971709" name="getter" index="1Hhtcw" />
      </concept>
      <concept id="1225900081164" name="jetbrains.mps.lang.editor.structure.CellModel_ReadOnlyModelAccessor" flags="sg" stub="3708815482283559694" index="1HlG4h">
        <child id="1225900141900" name="modelAccessor" index="1HlULh" />
      </concept>
      <concept id="1176717841777" name="jetbrains.mps.lang.editor.structure.QueryFunction_ModelAccess_Getter" flags="in" index="3TQlhw" />
      <concept id="1166049232041" name="jetbrains.mps.lang.editor.structure.AbstractComponent" flags="ng" index="1XWOmA">
        <reference id="1166049300910" name="conceptDeclaration" index="1XX52x" />
      </concept>
    </language>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1080223426719" name="jetbrains.mps.baseLanguage.structure.OrExpression" flags="nn" index="22lmx$" />
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1145552977093" name="jetbrains.mps.baseLanguage.structure.GenericNewExpression" flags="nn" index="2ShNRf">
        <child id="1145553007750" name="creator" index="2ShVmc" />
      </concept>
      <concept id="1137021947720" name="jetbrains.mps.baseLanguage.structure.ConceptFunction" flags="in" index="2VMwT0">
        <child id="1137022507850" name="body" index="2VODD2" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1081256982272" name="jetbrains.mps.baseLanguage.structure.InstanceOfExpression" flags="nn" index="2ZW3vV">
        <child id="1081256993305" name="classType" index="2ZW6by" />
        <child id="1081256993304" name="leftExpression" index="2ZW6bz" />
      </concept>
      <concept id="1070534058343" name="jetbrains.mps.baseLanguage.structure.NullLiteral" flags="nn" index="10Nm6u" />
      <concept id="1070534934090" name="jetbrains.mps.baseLanguage.structure.CastExpression" flags="nn" index="10QFUN">
        <child id="1070534934091" name="type" index="10QFUM" />
        <child id="1070534934092" name="expression" index="10QFUP" />
      </concept>
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068581242878" name="jetbrains.mps.baseLanguage.structure.ReturnStatement" flags="nn" index="3cpWs6">
        <child id="1068581517676" name="expression" index="3cqZAk" />
      </concept>
      <concept id="1068581242864" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclarationStatement" flags="nn" index="3cpWs8">
        <child id="1068581242865" name="localVariableDeclaration" index="3cpWs9" />
      </concept>
      <concept id="1068581242863" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclaration" flags="nr" index="3cpWsn" />
      <concept id="1079359253375" name="jetbrains.mps.baseLanguage.structure.ParenthesizedExpression" flags="nn" index="1eOMI4">
        <child id="1079359253376" name="expression" index="1eOMHV" />
      </concept>
      <concept id="1081516740877" name="jetbrains.mps.baseLanguage.structure.NotExpression" flags="nn" index="3fqX7Q">
        <child id="1081516765348" name="expression" index="3fr31v" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1212685548494" name="jetbrains.mps.baseLanguage.structure.ClassCreator" flags="nn" index="1pGfFk" />
      <concept id="1107535904670" name="jetbrains.mps.baseLanguage.structure.ClassifierType" flags="in" index="3uibUv">
        <reference id="1107535924139" name="classifier" index="3uigEE" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
      <concept id="1073239437375" name="jetbrains.mps.baseLanguage.structure.NotEqualsExpression" flags="nn" index="3y3z36" />
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <property id="1156234966388" name="shortDescription" index="OYnhT" />
      </concept>
      <concept id="1196978630214" name="jetbrains.mps.lang.core.structure.IResolveInfo" flags="ngI" index="2Lv6Xg">
        <property id="1196978656277" name="resolveInfo" index="2Lvdk3" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="24kQdi" id="f9QWLPwnlZ">
    <ref role="1XX52x" to="rih5:f9QWLPw3Ry" resolve="ElementFile" />
    <node concept="3F2HdR" id="f9QWLPwnm0" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:f9QWLPw3R$" resolve="elements" />
      <node concept="2iRkQZ" id="f9QWLPwnm1" role="2czzBx" />
    </node>
  </node>
  <node concept="PKFIW" id="4k0ISXwtF3X">
    <property role="TrG5h" value="ElementHeader" />
    <ref role="1XX52x" to="rih5:4P1t5ufdlks" resolve="IArqnElement" />
    <node concept="3EZMnI" id="4k0ISXwwn4c" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwwn4d" role="2iSdaV" />
      <node concept="3F0A7n" id="4k0ISXwwn4e" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="4k0ISXwwn4f" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwwn4g" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
        <node concept="pVoyu" id="4k0ISXwwn4h" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwwn4i" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="Vb9p2" id="4k0ISXwwn4j" role="3F10Kt">
          <property role="Vbekb" value="g1_kEg4/ITALIC" />
        </node>
      </node>
      <node concept="3gTLQM" id="52PjZ2jo_OX" role="3EZMnx">
        <node concept="pVoyu" id="52PjZ2jo_OY" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="52PjZ2jo_OZ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="3Fmcul" id="52PjZ2jo_P0" role="3FoqZy">
          <node concept="3clFbS" id="52PjZ2joJyn" role="2VODD2">
            <node concept="3cpWs8" id="52PjZ2joJxQ" role="3cqZAp">
              <node concept="3cpWsn" id="52PjZ2joJxP" role="3cpWs9">
                <property role="TrG5h" value="actions" />
                <node concept="3uibUv" id="52PjZ2joJxR" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
                <node concept="2OqwBi" id="52PjZ2joZ2p" role="33vP2m">
                  <node concept="2YIFZM" id="52PjZ2joQUa" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="52PjZ2joZ2q" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="52PjZ2joZ2r" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.actions" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="52PjZ2joJxV" role="3cqZAp">
              <node concept="2ZW3vV" id="52PjZ2joJxY" role="3clFbw">
                <node concept="37vLTw" id="52PjZ2joJxW" role="2ZW6bz">
                  <ref role="3cqZAo" node="52PjZ2joJxP" resolve="actions" />
                </node>
                <node concept="3uibUv" id="52PjZ2joJxX" role="2ZW6by">
                  <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                </node>
              </node>
              <node concept="3clFbS" id="52PjZ2joJy0" role="3clFbx">
                <node concept="3cpWs8" id="52PjZ2joJy2" role="3cqZAp">
                  <node concept="3cpWsn" id="52PjZ2joJy1" role="3cpWs9">
                    <property role="TrG5h" value="view" />
                    <node concept="3uibUv" id="52PjZ2joJy3" role="1tU5fm">
                      <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                    </node>
                    <node concept="2OqwBi" id="52PjZ2joQUo" role="33vP2m">
                      <node concept="1eOMI4" id="52PjZ2joJy8" role="2Oq$k0">
                        <node concept="10QFUN" id="52PjZ2joJy5" role="1eOMHV">
                          <node concept="37vLTw" id="52PjZ2joJy6" role="10QFUP">
                            <ref role="3cqZAo" node="52PjZ2joJxP" resolve="actions" />
                          </node>
                          <node concept="3uibUv" id="52PjZ2joJy7" role="10QFUM">
                            <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                          </node>
                        </node>
                      </node>
                      <node concept="liA8E" id="52PjZ2joQUp" role="2OqNvi">
                        <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                        <node concept="pncrf" id="52PjZ2joQUq" role="37wK5m" />
                        <node concept="Xl_RD" id="52PjZ2joQUr" role="37wK5m">
                          <property role="Xl_RC" value="descriptionView" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbJ" id="52PjZ2joJyb" role="3cqZAp">
                  <node concept="2ZW3vV" id="52PjZ2joJye" role="3clFbw">
                    <node concept="37vLTw" id="52PjZ2joJyc" role="2ZW6bz">
                      <ref role="3cqZAo" node="52PjZ2joJy1" resolve="view" />
                    </node>
                    <node concept="3uibUv" id="52PjZ2joJyd" role="2ZW6by">
                      <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                    </node>
                  </node>
                  <node concept="3clFbS" id="52PjZ2joJyg" role="3clFbx">
                    <node concept="3cpWs6" id="52PjZ2joJyh" role="3cqZAp">
                      <node concept="10QFUN" id="52PjZ2joJyi" role="3cqZAk">
                        <node concept="37vLTw" id="52PjZ2joJyj" role="10QFUP">
                          <ref role="3cqZAo" node="52PjZ2joJy1" resolve="view" />
                        </node>
                        <node concept="3uibUv" id="52PjZ2joJyk" role="10QFUM">
                          <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="52PjZ2joJyl" role="3cqZAp">
              <node concept="2ShNRf" id="52PjZ2joQUs" role="3cqZAk">
                <node concept="1pGfFk" id="52PjZ2joYXZ" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;()" resolve="JPanel" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJkl">
    <ref role="1XX52x" to="rih5:4P1t5ufdljC" resolve="AssetRef" />
    <node concept="1iCGBv" id="4k0ISXwuJkm" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:4P1t5ufdlk$" resolve="target" />
      <node concept="1sVBvm" id="4k0ISXwuJkn" role="1sWHZn">
        <node concept="3F0A7n" id="4k0ISXwuJko" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJkp">
    <ref role="1XX52x" to="rih5:4P1t5ufdljT" resolve="AttackStepRef" />
    <node concept="1iCGBv" id="4k0ISXwuJkq" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:4P1t5ufdll4" resolve="target" />
      <node concept="1sVBvm" id="4k0ISXwuJkr" role="1sWHZn">
        <node concept="3F0A7n" id="4k0ISXwuJks" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJkt">
    <ref role="1XX52x" to="rih5:4P1t5ufdljI" resolve="ControlRef" />
    <node concept="1iCGBv" id="4k0ISXwuJku" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:4P1t5ufdlkE" resolve="target" />
      <node concept="1sVBvm" id="4k0ISXwuJkv" role="1sWHZn">
        <node concept="3F0A7n" id="4k0ISXwuJkw" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJkx">
    <ref role="1XX52x" to="rih5:4P1t5ufdljF" resolve="ConsequenceRef" />
    <node concept="1iCGBv" id="4k0ISXwuJky" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:4P1t5ufdlkB" resolve="target" />
      <node concept="1sVBvm" id="4k0ISXwuJkz" role="1sWHZn">
        <node concept="3F0A7n" id="4k0ISXwuJk$" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJk_">
    <ref role="1XX52x" to="rih5:4P1t5ufdljD" resolve="DataRef" />
    <node concept="1iCGBv" id="4k0ISXwuJkA" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:4P1t5ufdlk_" resolve="target" />
      <node concept="1sVBvm" id="4k0ISXwuJkB" role="1sWHZn">
        <node concept="3F0A7n" id="4k0ISXwuJkC" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJkD">
    <ref role="1XX52x" to="rih5:4P1t5ufdljE" resolve="FunctionRef" />
    <node concept="1iCGBv" id="4k0ISXwuJkE" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:4P1t5ufdlkA" resolve="target" />
      <node concept="1sVBvm" id="4k0ISXwuJkF" role="1sWHZn">
        <node concept="3F0A7n" id="4k0ISXwuJkG" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJkH">
    <ref role="1XX52x" to="rih5:4P1t5ufdljH" resolve="RequirementRef" />
    <node concept="1iCGBv" id="4k0ISXwuJkI" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:4P1t5ufdlkD" resolve="target" />
      <node concept="1sVBvm" id="4k0ISXwuJkJ" role="1sWHZn">
        <node concept="3F0A7n" id="4k0ISXwuJkK" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJkL">
    <ref role="1XX52x" to="rih5:4P1t5ufdljG" resolve="RiskRef" />
    <node concept="1iCGBv" id="4k0ISXwuJkM" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:4P1t5ufdlkC" resolve="target" />
      <node concept="1sVBvm" id="4k0ISXwuJkN" role="1sWHZn">
        <node concept="3F0A7n" id="4k0ISXwuJkO" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJkP">
    <ref role="1XX52x" to="rih5:1UaPSoZEfMj" resolve="ThreatRef" />
    <node concept="1iCGBv" id="4k0ISXwuJkQ" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:1UaPSoZEfMm" resolve="target" />
      <node concept="1sVBvm" id="4k0ISXwuJkR" role="1sWHZn">
        <node concept="3F0A7n" id="4k0ISXwuJkS" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJkT">
    <ref role="1XX52x" to="rih5:4P1t5ufdljR" resolve="FactorRating" />
    <node concept="3EZMnI" id="4k0ISXwuJkU" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJkV" role="2iSdaV" />
      <node concept="1iCGBv" id="4k0ISXwuJkW" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdll1" resolve="factor" />
        <node concept="1sVBvm" id="4k0ISXwuJkX" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJkY" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="VechU" id="4k0ISXwuJkZ" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="4k0ISXwuJl0" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdll2" resolve="level" />
        <node concept="1sVBvm" id="4k0ISXwuJl1" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJl2" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJl3">
    <ref role="1XX52x" to="rih5:4P1t5ufdljQ" resolve="ImpactRating" />
    <node concept="3EZMnI" id="4k0ISXwuJl4" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJl5" role="2iSdaV" />
      <node concept="1iCGBv" id="4k0ISXwuJl6" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlkY" resolve="impactClass" />
        <node concept="1sVBvm" id="4k0ISXwuJl7" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJl8" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="VechU" id="4k0ISXwuJl9" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="4k0ISXwuJla" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlkZ" resolve="level" />
        <node concept="1sVBvm" id="4k0ISXwuJlb" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJlc" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJld">
    <ref role="1XX52x" to="rih5:4P1t5ufdljP" resolve="Concern" />
    <node concept="3EZMnI" id="4k0ISXwuJle" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJlf" role="2iSdaV" />
      <node concept="1iCGBv" id="4k0ISXwuJlg" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlkW" resolve="property" />
        <node concept="1sVBvm" id="4k0ISXwuJlh" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJli" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJlj" role="3EZMnx">
        <property role="3F0ifm" value="of" />
        <node concept="VechU" id="4k0ISXwuJlk" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="4k0ISXwuJll" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlkX" resolve="asset" />
        <node concept="1sVBvm" id="4k0ISXwuJlm" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJln" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJlA">
    <ref role="1XX52x" to="rih5:1UaPSoZEfMl" resolve="ImpactLimit" />
    <node concept="3EZMnI" id="4k0ISXwuJlB" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJlC" role="2iSdaV" />
      <node concept="1iCGBv" id="4k0ISXwuJlD" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:1UaPSoZEfMr" resolve="consequence" />
        <node concept="1sVBvm" id="4k0ISXwuJlE" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJlF" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="Vb9p2" id="4k0ISXwuJlG" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJlH" role="3EZMnx">
        <property role="3F0ifm" value=":" />
        <node concept="VechU" id="4k0ISXwuJlI" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="4k0ISXwuJlJ" role="3EZMnx">
        <property role="2czwfO" value=" ·" />
        <ref role="1NtTu8" to="rih5:1UaPSoZEfMq" resolve="impact" />
        <node concept="l2Vlx" id="4k0ISXwuJlL" role="2czzBx" />
        <node concept="3F0ifn" id="4k0ISXwuJlM" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="4k0ISXwuJlN" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJlO">
    <ref role="1XX52x" to="rih5:4P1t5ufdljX" resolve="Treatment" />
    <node concept="3EZMnI" id="4k0ISXwuJlP" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJlQ" role="2iSdaV" />
      <node concept="1iCGBv" id="4k0ISXwuJlR" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdllh" resolve="decision" />
        <node concept="1sVBvm" id="4k0ISXwuJlS" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJlT" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="Vb9p2" id="4k0ISXwuJlU" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3gTLQM" id="5a1sqSFF$cN" role="3EZMnx">
        <node concept="pVoyu" id="5a1sqSFF$cO" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="5a1sqSFF$cP" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="3Fmcul" id="5a1sqSFF$cQ" role="3FoqZy">
          <node concept="3clFbS" id="5a1sqSFFPhL" role="2VODD2">
            <node concept="3cpWs8" id="5a1sqSFFPhg" role="3cqZAp">
              <node concept="3cpWsn" id="5a1sqSFFPhf" role="3cpWs9">
                <property role="TrG5h" value="actions" />
                <node concept="3uibUv" id="5a1sqSFFPhh" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
                <node concept="2OqwBi" id="5a1sqSFFXqt" role="33vP2m">
                  <node concept="2YIFZM" id="5a1sqSFFPie" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="5a1sqSFFXqu" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="5a1sqSFFXqv" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.actions" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="5a1sqSFFPhl" role="3cqZAp">
              <node concept="2ZW3vV" id="5a1sqSFFPho" role="3clFbw">
                <node concept="37vLTw" id="5a1sqSFFPhm" role="2ZW6bz">
                  <ref role="3cqZAo" node="5a1sqSFFPhf" resolve="actions" />
                </node>
                <node concept="3uibUv" id="5a1sqSFFPhn" role="2ZW6by">
                  <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                </node>
              </node>
              <node concept="3clFbS" id="5a1sqSFFPhq" role="3clFbx">
                <node concept="3cpWs8" id="5a1sqSFFPhs" role="3cqZAp">
                  <node concept="3cpWsn" id="5a1sqSFFPhr" role="3cpWs9">
                    <property role="TrG5h" value="view" />
                    <node concept="3uibUv" id="5a1sqSFFPht" role="1tU5fm">
                      <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                    </node>
                    <node concept="2OqwBi" id="5a1sqSFFPis" role="33vP2m">
                      <node concept="1eOMI4" id="5a1sqSFFPhy" role="2Oq$k0">
                        <node concept="10QFUN" id="5a1sqSFFPhv" role="1eOMHV">
                          <node concept="37vLTw" id="5a1sqSFFPhw" role="10QFUP">
                            <ref role="3cqZAo" node="5a1sqSFFPhf" resolve="actions" />
                          </node>
                          <node concept="3uibUv" id="5a1sqSFFPhx" role="10QFUM">
                            <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                          </node>
                        </node>
                      </node>
                      <node concept="liA8E" id="5a1sqSFFPit" role="2OqNvi">
                        <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                        <node concept="pncrf" id="5a1sqSFFPiu" role="37wK5m" />
                        <node concept="Xl_RD" id="5a1sqSFFPiv" role="37wK5m">
                          <property role="Xl_RC" value="textView:rationale" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbJ" id="5a1sqSFFPh_" role="3cqZAp">
                  <node concept="2ZW3vV" id="5a1sqSFFPhC" role="3clFbw">
                    <node concept="37vLTw" id="5a1sqSFFPhA" role="2ZW6bz">
                      <ref role="3cqZAo" node="5a1sqSFFPhr" resolve="view" />
                    </node>
                    <node concept="3uibUv" id="5a1sqSFFPhB" role="2ZW6by">
                      <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                    </node>
                  </node>
                  <node concept="3clFbS" id="5a1sqSFFPhE" role="3clFbx">
                    <node concept="3cpWs6" id="5a1sqSFFPhF" role="3cqZAp">
                      <node concept="10QFUN" id="5a1sqSFFPhG" role="3cqZAk">
                        <node concept="37vLTw" id="5a1sqSFFPhH" role="10QFUP">
                          <ref role="3cqZAo" node="5a1sqSFFPhr" resolve="view" />
                        </node>
                        <node concept="3uibUv" id="5a1sqSFFPhI" role="10QFUM">
                          <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="5a1sqSFFPhJ" role="3cqZAp">
              <node concept="2ShNRf" id="5a1sqSFFPiw" role="3cqZAk">
                <node concept="1pGfFk" id="5a1sqSFFXm3" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;()" resolve="JPanel" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJm1">
    <ref role="1XX52x" to="rih5:4P1t5ufdljU" resolve="Propagation" />
    <node concept="3EZMnI" id="4k0ISXwuJm2" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJm3" role="2iSdaV" />
      <node concept="1iCGBv" id="4k0ISXwuJm4" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdll6" resolve="operation" />
        <node concept="1sVBvm" id="4k0ISXwuJm5" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJm6" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="Vb9p2" id="4k0ISXwuJm7" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJm8" role="3EZMnx">
        <property role="3F0ifm" value="(" />
      </node>
      <node concept="3F2HdR" id="4k0ISXwuJm9" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:4P1t5ufdll5" resolve="nodes" />
        <node concept="l2Vlx" id="4k0ISXwuJmb" role="2czzBx" />
        <node concept="3F0ifn" id="4k0ISXwuJmc" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="4k0ISXwuJmd" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJme" role="3EZMnx">
        <property role="3F0ifm" value=")" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJmf">
    <ref role="1XX52x" to="rih5:4P1t5ufdljN" resolve="DataFlow" />
    <node concept="3EZMnI" id="4k0ISXwuJmg" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJmh" role="2iSdaV" />
      <node concept="3F0A7n" id="4k0ISXwuJmi" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="4k0ISXwuJmj" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="1iCGBv" id="4k0ISXwuJmk" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlkQ" resolve="source" />
        <node concept="1sVBvm" id="4k0ISXwuJml" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJmm" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJmn" role="3EZMnx">
        <property role="3F0ifm" value="→" />
        <node concept="VechU" id="4k0ISXwuJmo" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="4k0ISXwuJmp" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlkR" resolve="target" />
        <node concept="1sVBvm" id="4k0ISXwuJmq" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJmr" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJms" role="3EZMnx">
        <property role="3F0ifm" value="transfers" />
        <node concept="pVoyu" id="4k0ISXwuJmt" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwuJmu" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwuJmv" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="4k0ISXwuJmw" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlkO" resolve="transfers" />
        <node concept="l2Vlx" id="4k0ISXwuJmy" role="2czzBx" />
        <node concept="3F0ifn" id="4k0ISXwuJmz" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="4k0ISXwuJm$" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJm_" role="3EZMnx">
        <property role="3F0ifm" value="functions" />
        <node concept="pVoyu" id="4k0ISXwuJmA" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwuJmB" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwuJmC" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="4k0ISXwuJmD" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlkP" resolve="functions" />
        <node concept="l2Vlx" id="4k0ISXwuJmF" role="2czzBx" />
        <node concept="3F0ifn" id="4k0ISXwuJmG" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="4k0ISXwuJmH" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJmI">
    <ref role="1XX52x" to="rih5:4P1t5ufdljJ" resolve="Component" />
    <node concept="3EZMnI" id="4k0ISXwuJmJ" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJmK" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwuJmL" role="3EZMnx">
        <property role="3F0ifm" value="component" />
        <node concept="Vb9p2" id="4k0ISXwuJmM" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwuJmN" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="4k0ISXwuJmO" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="3NVqU10156x" role="3EZMnx">
        <property role="3F0ifm" value="part of" />
        <node concept="pVoyu" id="3NVqU10156y" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3NVqU10156z" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3NVqU10156$" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
        <node concept="pkWqt" id="7D3YWVAli1m" role="pqm2j">
          <node concept="3clFbS" id="7D3YWVAli1n" role="2VODD2">
            <node concept="3cpWs8" id="7D3YWVAli1o" role="3cqZAp">
              <node concept="3cpWsn" id="7D3YWVAli1p" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="7D3YWVAli1q" role="33vP2m">
                  <node concept="2YIFZM" id="7D3YWVAli1r" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="7D3YWVAli1s" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="7D3YWVAli1t" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="7D3YWVAli1u" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="7D3YWVAli1v" role="3cqZAp">
              <node concept="22lmx$" id="7D3YWVAli1w" role="3cqZAk">
                <node concept="3fqX7Q" id="7D3YWVAli1x" role="3uHU7B">
                  <node concept="1eOMI4" id="7D3YWVAli1y" role="3fr31v">
                    <node concept="2ZW3vV" id="7D3YWVAli1z" role="1eOMHV">
                      <node concept="37vLTw" id="7D3YWVAli1$" role="2ZW6bz">
                        <ref role="3cqZAo" node="7D3YWVAli1p" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="7D3YWVAli1_" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="7D3YWVAli1A" role="3uHU7w">
                  <node concept="2OqwBi" id="7D3YWVAli1B" role="3uHU7B">
                    <node concept="1eOMI4" id="7D3YWVAli1C" role="2Oq$k0">
                      <node concept="10QFUN" id="7D3YWVAli1D" role="1eOMHV">
                        <node concept="3uibUv" id="7D3YWVAli1E" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="7D3YWVAli1F" role="10QFUP">
                          <ref role="3cqZAo" node="7D3YWVAli1p" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="7D3YWVAli1G" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="7D3YWVAli1H" role="37wK5m" />
                      <node concept="Xl_RD" id="7D3YWVAli1I" role="37wK5m">
                        <property role="Xl_RC" value="show:partOf" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="7D3YWVAli1J" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="1iCGBv" id="3NVqU10156B" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:3NVqU100EtH" resolve="partOf" />
        <node concept="1sVBvm" id="3NVqU10156C" role="1sWHZn">
          <node concept="3F0A7n" id="3NVqU10156D" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="pkWqt" id="7D3YWVAljIq" role="pqm2j">
          <node concept="3clFbS" id="7D3YWVAljIr" role="2VODD2">
            <node concept="3cpWs8" id="7D3YWVAljIs" role="3cqZAp">
              <node concept="3cpWsn" id="7D3YWVAljIt" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="7D3YWVAljIu" role="33vP2m">
                  <node concept="2YIFZM" id="7D3YWVAljIv" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="7D3YWVAljIw" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="7D3YWVAljIx" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="7D3YWVAljIy" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="7D3YWVAljIz" role="3cqZAp">
              <node concept="22lmx$" id="7D3YWVAljI$" role="3cqZAk">
                <node concept="3fqX7Q" id="7D3YWVAljI_" role="3uHU7B">
                  <node concept="1eOMI4" id="7D3YWVAljIA" role="3fr31v">
                    <node concept="2ZW3vV" id="7D3YWVAljIB" role="1eOMHV">
                      <node concept="37vLTw" id="7D3YWVAljIC" role="2ZW6bz">
                        <ref role="3cqZAo" node="7D3YWVAljIt" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="7D3YWVAljID" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="7D3YWVAljIE" role="3uHU7w">
                  <node concept="2OqwBi" id="7D3YWVAljIF" role="3uHU7B">
                    <node concept="1eOMI4" id="7D3YWVAljIG" role="2Oq$k0">
                      <node concept="10QFUN" id="7D3YWVAljIH" role="1eOMHV">
                        <node concept="3uibUv" id="7D3YWVAljII" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="7D3YWVAljIJ" role="10QFUP">
                          <ref role="3cqZAo" node="7D3YWVAljIt" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="7D3YWVAljIK" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="7D3YWVAljIL" role="37wK5m" />
                      <node concept="Xl_RD" id="7D3YWVAljIM" role="37wK5m">
                        <property role="Xl_RC" value="show:partOf" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="7D3YWVAljIN" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="3V6KUF7Gh3e" role="3EZMnx">
        <property role="3F0ifm" value="runs on" />
        <node concept="pVoyu" id="3V6KUF7Gh3f" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3V6KUF7Gh3g" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3V6KUF7Gh3h" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
        <node concept="pkWqt" id="2tyjuWyV3d7" role="pqm2j">
          <node concept="3clFbS" id="2tyjuWyV3d8" role="2VODD2">
            <node concept="3cpWs8" id="2tyjuWyVkhn" role="3cqZAp">
              <node concept="3cpWsn" id="2tyjuWyVkhm" role="3cpWs9">
                <property role="TrG5h" value="values" />
                <node concept="3uibUv" id="2tyjuWyVkho" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
                <node concept="2OqwBi" id="2tyjuWyVlYK" role="33vP2m">
                  <node concept="2YIFZM" id="2tyjuWyVki8" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="2tyjuWyVlYL" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="2tyjuWyVlYM" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="2tyjuWyVkhs" role="3cqZAp">
              <node concept="22lmx$" id="2tyjuWyVkht" role="3cqZAk">
                <node concept="3fqX7Q" id="2tyjuWyVkhu" role="3uHU7B">
                  <node concept="1eOMI4" id="2tyjuWyVkhy" role="3fr31v">
                    <node concept="2ZW3vV" id="2tyjuWyVkhx" role="1eOMHV">
                      <node concept="37vLTw" id="2tyjuWyVkhv" role="2ZW6bz">
                        <ref role="3cqZAo" node="2tyjuWyVkhm" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="2tyjuWyVkhw" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="2tyjuWyVkhz" role="3uHU7w">
                  <node concept="2OqwBi" id="2tyjuWyVkim" role="3uHU7B">
                    <node concept="1eOMI4" id="2tyjuWyVkhC" role="2Oq$k0">
                      <node concept="10QFUN" id="2tyjuWyVkh_" role="1eOMHV">
                        <node concept="37vLTw" id="2tyjuWyVkhA" role="10QFUP">
                          <ref role="3cqZAo" node="2tyjuWyVkhm" resolve="values" />
                        </node>
                        <node concept="3uibUv" id="2tyjuWyVkhB" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="2tyjuWyVkin" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="2tyjuWyVkio" role="37wK5m" />
                      <node concept="Xl_RD" id="2tyjuWyVkip" role="37wK5m">
                        <property role="Xl_RC" value="runsOnShown" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="2tyjuWyVkhF" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="1iCGBv" id="3V6KUF7Gh3k" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:3V6KUF7DBod" resolve="runsOn" />
        <node concept="1sVBvm" id="3V6KUF7Gh3l" role="1sWHZn">
          <node concept="3F0A7n" id="3V6KUF7Gh3m" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="pkWqt" id="2tyjuWyVkhh" role="pqm2j">
          <node concept="3clFbS" id="2tyjuWyVkhi" role="2VODD2">
            <node concept="3cpWs8" id="2tyjuWyVnkS" role="3cqZAp">
              <node concept="3cpWsn" id="2tyjuWyVnkR" role="3cpWs9">
                <property role="TrG5h" value="values" />
                <node concept="3uibUv" id="2tyjuWyVnkT" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
                <node concept="2OqwBi" id="2tyjuWyVnqj" role="33vP2m">
                  <node concept="2YIFZM" id="2tyjuWyVnlC" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="2tyjuWyVnqk" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="2tyjuWyVnql" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="2tyjuWyVnkX" role="3cqZAp">
              <node concept="22lmx$" id="2tyjuWyVnkY" role="3cqZAk">
                <node concept="3fqX7Q" id="2tyjuWyVnkZ" role="3uHU7B">
                  <node concept="1eOMI4" id="2tyjuWyVnl3" role="3fr31v">
                    <node concept="2ZW3vV" id="2tyjuWyVnl2" role="1eOMHV">
                      <node concept="37vLTw" id="2tyjuWyVnl0" role="2ZW6bz">
                        <ref role="3cqZAo" node="2tyjuWyVnkR" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="2tyjuWyVnl1" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="2tyjuWyVnl4" role="3uHU7w">
                  <node concept="2OqwBi" id="2tyjuWyVnlQ" role="3uHU7B">
                    <node concept="1eOMI4" id="2tyjuWyVnl9" role="2Oq$k0">
                      <node concept="10QFUN" id="2tyjuWyVnl6" role="1eOMHV">
                        <node concept="37vLTw" id="2tyjuWyVnl7" role="10QFUP">
                          <ref role="3cqZAo" node="2tyjuWyVnkR" resolve="values" />
                        </node>
                        <node concept="3uibUv" id="2tyjuWyVnl8" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="2tyjuWyVnlR" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="2tyjuWyVnlS" role="37wK5m" />
                      <node concept="Xl_RD" id="2tyjuWyVnlT" role="37wK5m">
                        <property role="Xl_RC" value="runsOnShown" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="2tyjuWyVnlc" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="tmbqnt2CQR" role="3EZMnx">
        <property role="3F0ifm" value="instance of" />
        <node concept="pVoyu" id="tmbqnt2CQS" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="tmbqnt2CQT" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="tmbqnt2CQU" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="tmbqnt2CQX" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:tmbqnt023n" resolve="instanceOf" />
        <node concept="1sVBvm" id="tmbqnt2CQY" role="1sWHZn">
          <node concept="3F0A7n" id="tmbqnt2CQZ" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="3V6KUF7Gh3p" role="3EZMnx">
        <property role="3F0ifm" value="type" />
        <node concept="pVoyu" id="3V6KUF7Gh3q" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3V6KUF7Gh3r" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3V6KUF7Gh3s" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="3V43oOQMAUU" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:3V43oOQJVDB" resolve="type" />
        <node concept="1sVBvm" id="3V43oOQMAUV" role="1sWHZn">
          <node concept="3F0A7n" id="3V43oOQMAUW" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="3NVqU10156G" role="3EZMnx">
        <property role="3F0ifm" value="stores" />
        <node concept="pVoyu" id="3NVqU10156H" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3NVqU10156I" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3NVqU10156J" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="3NVqU10156M" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:3NVqU100EtK" resolve="stores" />
        <node concept="3F0ifn" id="3NVqU10156O" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="3NVqU10156P" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="l2Vlx" id="3NVqU10156Q" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="tmbqnt2CR2" role="3EZMnx">
        <property role="3F0ifm" value="parts" />
        <node concept="pVoyu" id="tmbqnt2CR3" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="tmbqnt2CR4" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="tmbqnt2CR5" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="tmbqnt2CR8" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:tmbqnt023q" resolve="parts" />
        <node concept="2iRkQZ" id="tmbqnt2CRa" role="2czzBx" />
        <node concept="pVoyu" id="tmbqnt2CRb" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="tmbqnt2CRc" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="3F0ifn" id="tmbqnt2CRd" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="tmbqnt2CRe" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJmP" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwuJmQ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJmR">
    <ref role="1XX52x" to="rih5:4P1t5ufdljL" resolve="Function" />
    <node concept="3EZMnI" id="4k0ISXwuJmS" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJmT" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwuJmU" role="3EZMnx">
        <property role="3F0ifm" value="function" />
        <node concept="Vb9p2" id="4k0ISXwuJmV" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwuJmW" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="4k0ISXwuJmX" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJmY" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwuJmZ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJn0">
    <ref role="1XX52x" to="rih5:4P1t5ufdljK" resolve="Data" />
    <node concept="3EZMnI" id="4k0ISXwuJn1" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJn2" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwuJn3" role="3EZMnx">
        <property role="3F0ifm" value="data" />
        <node concept="Vb9p2" id="4k0ISXwuJn4" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwuJn5" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="4k0ISXwuJn6" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="3NVqU10156T" role="3EZMnx">
        <property role="3F0ifm" value="instance of" />
        <node concept="pVoyu" id="3NVqU10156U" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3NVqU10156V" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3NVqU10156W" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="3NVqU10156Z" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:3NVqU100EtN" resolve="instanceOf" />
        <node concept="1sVBvm" id="3NVqU101570" role="1sWHZn">
          <node concept="3F0A7n" id="3NVqU101571" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJn7" role="3EZMnx">
        <property role="3F0ifm" value="functions" />
        <node concept="pVoyu" id="4k0ISXwuJn8" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwuJn9" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwuJna" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="4k0ISXwuJnb" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlkH" resolve="functions" />
        <node concept="l2Vlx" id="4k0ISXwuJnd" role="2czzBx" />
        <node concept="3F0ifn" id="4k0ISXwuJne" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="4k0ISXwuJnf" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJng" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwuJnh" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJni">
    <ref role="1XX52x" to="rih5:4P1t5ufdljM" resolve="Channel" />
    <node concept="3EZMnI" id="4k0ISXwxKkF" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwxKkG" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwxKkH" role="3EZMnx">
        <property role="3F0ifm" value="channel" />
        <node concept="Vb9p2" id="4k0ISXwxKkI" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwxKkJ" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="4k0ISXwxKkK" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKkL" role="3EZMnx">
        <property role="3F0ifm" value="data flows" />
        <node concept="pVoyu" id="4k0ISXwxKkM" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKkN" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKkO" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwxKkP" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwxKkS" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwxKkT" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdlkM" resolve="dataFlows" />
          <node concept="l2Vlx" id="4k0ISXwxKkV" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwxKkW" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwxKkX" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwxKkY" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="4k0ISXwxKkZ" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="lj46D" id="4k0ISXwxKl0" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pVoyu" id="3dYHC9qwiM1" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKl1" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwxKl2" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJnB">
    <ref role="1XX52x" to="rih5:4P1t5ufdljO" resolve="Consequence" />
    <node concept="3EZMnI" id="4k0ISXw$PVS" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXw$PVT" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXw$PVU" role="3EZMnx">
        <property role="3F0ifm" value="consequence" />
        <node concept="Vb9p2" id="4k0ISXw$PVV" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXw$PVW" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="4k0ISXw$PVX" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="PMmxH" id="4k0ISXw$PVY" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXw$OXj" resolve="ComputedResult" />
      </node>
      <node concept="3F0ifn" id="4k0ISXw$PVZ" role="3EZMnx">
        <property role="3F0ifm" value="concerns" />
        <node concept="pVoyu" id="4k0ISXw$PW0" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXw$PW1" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXw$PW2" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="4k0ISXw$PW3" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlkT" resolve="concerns" />
        <node concept="l2Vlx" id="4k0ISXw$PW5" role="2czzBx" />
        <node concept="3F0ifn" id="4k0ISXw$PW6" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="4k0ISXw$PW7" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXw$PW8" role="3EZMnx">
        <property role="3F0ifm" value="impact" />
        <node concept="pVoyu" id="4k0ISXw$PW9" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXw$PWa" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXw$PWb" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="4k0ISXw$PWc" role="3EZMnx">
        <property role="2czwfO" value=" ·" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlkU" resolve="impact" />
        <node concept="l2Vlx" id="4k0ISXw$PWe" role="2czzBx" />
        <node concept="3F0ifn" id="4k0ISXw$PWf" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="4k0ISXw$PWg" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXw$PWh" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXw$PWi" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJo2">
    <ref role="1XX52x" to="rih5:4P1t5ufdljV" resolve="Control" />
    <node concept="3EZMnI" id="5lPV9AggIAo" role="2wV5jI">
      <node concept="l2Vlx" id="5lPV9AggIAp" role="2iSdaV" />
      <node concept="3F0ifn" id="5lPV9AggIAq" role="3EZMnx">
        <property role="3F0ifm" value="control" />
        <node concept="Vb9p2" id="5lPV9AggIAr" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="5lPV9AggIAs" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="5lPV9AggIAt" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="1nk9htSGtHs" role="3EZMnx">
        <property role="3F0ifm" value="status" />
        <node concept="pVoyu" id="1nk9htSGtHt" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="1nk9htSGtHu" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="1nk9htSGtHv" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="1nk9htSGILC" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:1nk9htSGtHm" resolve="status" />
      </node>
      <node concept="PMmxH" id="6vMimNYjYlt" role="3EZMnx">
        <ref role="PMmxG" node="6vMimNYjYkB" resolve="ComputedBreakRating" />
        <node concept="pkWqt" id="1TU2MgQOhhJ" role="pqm2j">
          <node concept="3clFbS" id="1TU2MgQOhhK" role="2VODD2">
            <node concept="3cpWs8" id="1TU2MgQOhhL" role="3cqZAp">
              <node concept="3cpWsn" id="1TU2MgQOhhM" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="1TU2MgQOhhN" role="33vP2m">
                  <node concept="2YIFZM" id="1TU2MgQOhhO" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="1TU2MgQOhhP" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="1TU2MgQOhhQ" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="1TU2MgQOhhR" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="1TU2MgQOhhS" role="3cqZAp">
              <node concept="22lmx$" id="1TU2MgQOhhT" role="3cqZAk">
                <node concept="3fqX7Q" id="1TU2MgQOhhU" role="3uHU7B">
                  <node concept="1eOMI4" id="1TU2MgQOhhV" role="3fr31v">
                    <node concept="2ZW3vV" id="1TU2MgQOhhW" role="1eOMHV">
                      <node concept="37vLTw" id="1TU2MgQOhhX" role="2ZW6bz">
                        <ref role="3cqZAo" node="1TU2MgQOhhM" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="1TU2MgQOhhY" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="1TU2MgQOhhZ" role="3uHU7w">
                  <node concept="2OqwBi" id="1TU2MgQOhi0" role="3uHU7B">
                    <node concept="1eOMI4" id="1TU2MgQOhi1" role="2Oq$k0">
                      <node concept="10QFUN" id="1TU2MgQOhi2" role="1eOMHV">
                        <node concept="3uibUv" id="1TU2MgQOhi3" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="1TU2MgQOhi4" role="10QFUP">
                          <ref role="3cqZAo" node="1TU2MgQOhhM" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="1TU2MgQOhi5" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="1TU2MgQOhi6" role="37wK5m" />
                      <node concept="Xl_RD" id="1TU2MgQOhi7" role="37wK5m">
                        <property role="Xl_RC" value="show:breakRating" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="1TU2MgQOhi8" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="6vMimNYjYlw" role="3EZMnx">
        <property role="3F0ifm" value="control class" />
        <node concept="pVoyu" id="6vMimNYjYlx" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="6vMimNYjYly" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="6vMimNYjYlz" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
        <node concept="pkWqt" id="1TU2MgQOqm7" role="pqm2j">
          <node concept="3clFbS" id="1TU2MgQOqm8" role="2VODD2">
            <node concept="3cpWs8" id="1TU2MgQOqm9" role="3cqZAp">
              <node concept="3cpWsn" id="1TU2MgQOqma" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="1TU2MgQOqmb" role="33vP2m">
                  <node concept="2YIFZM" id="1TU2MgQOqmc" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="1TU2MgQOqmd" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="1TU2MgQOqme" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="1TU2MgQOqmf" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="1TU2MgQOqmg" role="3cqZAp">
              <node concept="22lmx$" id="1TU2MgQOqmh" role="3cqZAk">
                <node concept="3fqX7Q" id="1TU2MgQOqmi" role="3uHU7B">
                  <node concept="1eOMI4" id="1TU2MgQOqmj" role="3fr31v">
                    <node concept="2ZW3vV" id="1TU2MgQOqmk" role="1eOMHV">
                      <node concept="37vLTw" id="1TU2MgQOqml" role="2ZW6bz">
                        <ref role="3cqZAo" node="1TU2MgQOqma" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="1TU2MgQOqmm" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="1TU2MgQOqmn" role="3uHU7w">
                  <node concept="2OqwBi" id="1TU2MgQOqmo" role="3uHU7B">
                    <node concept="1eOMI4" id="1TU2MgQOqmp" role="2Oq$k0">
                      <node concept="10QFUN" id="1TU2MgQOqmq" role="1eOMHV">
                        <node concept="3uibUv" id="1TU2MgQOqmr" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="1TU2MgQOqms" role="10QFUP">
                          <ref role="3cqZAo" node="1TU2MgQOqma" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="1TU2MgQOqmt" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="1TU2MgQOqmu" role="37wK5m" />
                      <node concept="Xl_RD" id="1TU2MgQOqmv" role="37wK5m">
                        <property role="Xl_RC" value="show:controlClass" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="1TU2MgQOqmw" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="1iCGBv" id="6vMimNYjYlA" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:6vMimNYjOBG" resolve="controlClass" />
        <node concept="1sVBvm" id="6vMimNYjYlB" role="1sWHZn">
          <node concept="3F0A7n" id="6vMimNYjYlC" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="pkWqt" id="1TU2MgQOqrc" role="pqm2j">
          <node concept="3clFbS" id="1TU2MgQOqrd" role="2VODD2">
            <node concept="3cpWs8" id="1TU2MgQOqre" role="3cqZAp">
              <node concept="3cpWsn" id="1TU2MgQOqrf" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="1TU2MgQOqrg" role="33vP2m">
                  <node concept="2YIFZM" id="1TU2MgQOqrh" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="1TU2MgQOqri" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="1TU2MgQOqrj" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="1TU2MgQOqrk" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="1TU2MgQOqrl" role="3cqZAp">
              <node concept="22lmx$" id="1TU2MgQOqrm" role="3cqZAk">
                <node concept="3fqX7Q" id="1TU2MgQOqrn" role="3uHU7B">
                  <node concept="1eOMI4" id="1TU2MgQOqro" role="3fr31v">
                    <node concept="2ZW3vV" id="1TU2MgQOqrp" role="1eOMHV">
                      <node concept="37vLTw" id="1TU2MgQOqrq" role="2ZW6bz">
                        <ref role="3cqZAo" node="1TU2MgQOqrf" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="1TU2MgQOqrr" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="1TU2MgQOqrs" role="3uHU7w">
                  <node concept="2OqwBi" id="1TU2MgQOqrt" role="3uHU7B">
                    <node concept="1eOMI4" id="1TU2MgQOqru" role="2Oq$k0">
                      <node concept="10QFUN" id="1TU2MgQOqrv" role="1eOMHV">
                        <node concept="3uibUv" id="1TU2MgQOqrw" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="1TU2MgQOqrx" role="10QFUP">
                          <ref role="3cqZAo" node="1TU2MgQOqrf" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="1TU2MgQOqry" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="1TU2MgQOqrz" role="37wK5m" />
                      <node concept="Xl_RD" id="1TU2MgQOqr$" role="37wK5m">
                        <property role="Xl_RC" value="show:controlClass" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="1TU2MgQOqr_" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="6vMimNYjYlF" role="3EZMnx">
        <property role="3F0ifm" value="feasibility" />
        <node concept="pVoyu" id="6vMimNYjYlG" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="6vMimNYjYlH" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="6vMimNYjYlI" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
        <node concept="pkWqt" id="1TU2MgQOqwh" role="pqm2j">
          <node concept="3clFbS" id="1TU2MgQOqwi" role="2VODD2">
            <node concept="3cpWs8" id="1TU2MgQOqwj" role="3cqZAp">
              <node concept="3cpWsn" id="1TU2MgQOqwk" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="1TU2MgQOqwl" role="33vP2m">
                  <node concept="2YIFZM" id="1TU2MgQOqwm" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="1TU2MgQOqwn" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="1TU2MgQOqwo" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="1TU2MgQOqwp" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="1TU2MgQOqwq" role="3cqZAp">
              <node concept="22lmx$" id="1TU2MgQOqwr" role="3cqZAk">
                <node concept="3fqX7Q" id="1TU2MgQOqws" role="3uHU7B">
                  <node concept="1eOMI4" id="1TU2MgQOqwt" role="3fr31v">
                    <node concept="2ZW3vV" id="1TU2MgQOqwu" role="1eOMHV">
                      <node concept="37vLTw" id="1TU2MgQOqwv" role="2ZW6bz">
                        <ref role="3cqZAo" node="1TU2MgQOqwk" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="1TU2MgQOqww" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="1TU2MgQOqwx" role="3uHU7w">
                  <node concept="2OqwBi" id="1TU2MgQOqwy" role="3uHU7B">
                    <node concept="1eOMI4" id="1TU2MgQOqwz" role="2Oq$k0">
                      <node concept="10QFUN" id="1TU2MgQOqw$" role="1eOMHV">
                        <node concept="3uibUv" id="1TU2MgQOqw_" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="1TU2MgQOqwA" role="10QFUP">
                          <ref role="3cqZAo" node="1TU2MgQOqwk" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="1TU2MgQOqwB" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="1TU2MgQOqwC" role="37wK5m" />
                      <node concept="Xl_RD" id="1TU2MgQOqwD" role="37wK5m">
                        <property role="Xl_RC" value="show:feasibility" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="1TU2MgQOqwE" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3F2HdR" id="6vMimNYjYlL" role="3EZMnx">
        <property role="2czwfO" value=" ·" />
        <ref role="1NtTu8" to="rih5:1UaPSoZEfMn" resolve="feasibility" />
        <node concept="3F0ifn" id="6vMimNYjYlN" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="6vMimNYjYlO" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="l2Vlx" id="6vMimNYjYlP" role="2czzBx" />
        <node concept="pkWqt" id="1TU2MgQOq_m" role="pqm2j">
          <node concept="3clFbS" id="1TU2MgQOq_n" role="2VODD2">
            <node concept="3cpWs8" id="1TU2MgQOq_o" role="3cqZAp">
              <node concept="3cpWsn" id="1TU2MgQOq_p" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="1TU2MgQOq_q" role="33vP2m">
                  <node concept="2YIFZM" id="1TU2MgQOq_r" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="1TU2MgQOq_s" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="1TU2MgQOq_t" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="1TU2MgQOq_u" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="1TU2MgQOq_v" role="3cqZAp">
              <node concept="22lmx$" id="1TU2MgQOq_w" role="3cqZAk">
                <node concept="3fqX7Q" id="1TU2MgQOq_x" role="3uHU7B">
                  <node concept="1eOMI4" id="1TU2MgQOq_y" role="3fr31v">
                    <node concept="2ZW3vV" id="1TU2MgQOq_z" role="1eOMHV">
                      <node concept="37vLTw" id="1TU2MgQOq_$" role="2ZW6bz">
                        <ref role="3cqZAo" node="1TU2MgQOq_p" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="1TU2MgQOq__" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="1TU2MgQOq_A" role="3uHU7w">
                  <node concept="2OqwBi" id="1TU2MgQOq_B" role="3uHU7B">
                    <node concept="1eOMI4" id="1TU2MgQOq_C" role="2Oq$k0">
                      <node concept="10QFUN" id="1TU2MgQOq_D" role="1eOMHV">
                        <node concept="3uibUv" id="1TU2MgQOq_E" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="1TU2MgQOq_F" role="10QFUP">
                          <ref role="3cqZAo" node="1TU2MgQOq_p" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="1TU2MgQOq_G" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="1TU2MgQOq_H" role="37wK5m" />
                      <node concept="Xl_RD" id="1TU2MgQOq_I" role="37wK5m">
                        <property role="Xl_RC" value="show:feasibility" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="1TU2MgQOq_J" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="5lPV9AggIAu" role="3EZMnx">
        <property role="3F0ifm" value="threatened by" />
        <node concept="pVoyu" id="5lPV9AggIAv" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="5lPV9AggIAw" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="5lPV9AggIAx" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
        <node concept="pkWqt" id="1TU2MgQOqEr" role="pqm2j">
          <node concept="3clFbS" id="1TU2MgQOqEs" role="2VODD2">
            <node concept="3cpWs8" id="1TU2MgQOqEt" role="3cqZAp">
              <node concept="3cpWsn" id="1TU2MgQOqEu" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="1TU2MgQOqEv" role="33vP2m">
                  <node concept="2YIFZM" id="1TU2MgQOqEw" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="1TU2MgQOqEx" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="1TU2MgQOqEy" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="1TU2MgQOqEz" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="1TU2MgQOqE$" role="3cqZAp">
              <node concept="22lmx$" id="1TU2MgQOqE_" role="3cqZAk">
                <node concept="3fqX7Q" id="1TU2MgQOqEA" role="3uHU7B">
                  <node concept="1eOMI4" id="1TU2MgQOqEB" role="3fr31v">
                    <node concept="2ZW3vV" id="1TU2MgQOqEC" role="1eOMHV">
                      <node concept="37vLTw" id="1TU2MgQOqED" role="2ZW6bz">
                        <ref role="3cqZAo" node="1TU2MgQOqEu" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="1TU2MgQOqEE" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="1TU2MgQOqEF" role="3uHU7w">
                  <node concept="2OqwBi" id="1TU2MgQOqEG" role="3uHU7B">
                    <node concept="1eOMI4" id="1TU2MgQOqEH" role="2Oq$k0">
                      <node concept="10QFUN" id="1TU2MgQOqEI" role="1eOMHV">
                        <node concept="3uibUv" id="1TU2MgQOqEJ" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="1TU2MgQOqEK" role="10QFUP">
                          <ref role="3cqZAo" node="1TU2MgQOqEu" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="1TU2MgQOqEL" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="1TU2MgQOqEM" role="37wK5m" />
                      <node concept="Xl_RD" id="1TU2MgQOqEN" role="37wK5m">
                        <property role="Xl_RC" value="show:threatenedBy" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="1TU2MgQOqEO" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3F2HdR" id="5lPV9AggIAy" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:1UaPSoZEfM_" resolve="threatenedBy" />
        <node concept="l2Vlx" id="5lPV9AggIA$" role="2czzBx" />
        <node concept="3F0ifn" id="5lPV9AggIA_" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="5lPV9AggIAA" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="pkWqt" id="1TU2MgQOqJw" role="pqm2j">
          <node concept="3clFbS" id="1TU2MgQOqJx" role="2VODD2">
            <node concept="3cpWs8" id="1TU2MgQOqJy" role="3cqZAp">
              <node concept="3cpWsn" id="1TU2MgQOqJz" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="1TU2MgQOqJ$" role="33vP2m">
                  <node concept="2YIFZM" id="1TU2MgQOqJ_" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="1TU2MgQOqJA" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="1TU2MgQOqJB" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="1TU2MgQOqJC" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="1TU2MgQOqJD" role="3cqZAp">
              <node concept="22lmx$" id="1TU2MgQOqJE" role="3cqZAk">
                <node concept="3fqX7Q" id="1TU2MgQOqJF" role="3uHU7B">
                  <node concept="1eOMI4" id="1TU2MgQOqJG" role="3fr31v">
                    <node concept="2ZW3vV" id="1TU2MgQOqJH" role="1eOMHV">
                      <node concept="37vLTw" id="1TU2MgQOqJI" role="2ZW6bz">
                        <ref role="3cqZAo" node="1TU2MgQOqJz" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="1TU2MgQOqJJ" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="1TU2MgQOqJK" role="3uHU7w">
                  <node concept="2OqwBi" id="1TU2MgQOqJL" role="3uHU7B">
                    <node concept="1eOMI4" id="1TU2MgQOqJM" role="2Oq$k0">
                      <node concept="10QFUN" id="1TU2MgQOqJN" role="1eOMHV">
                        <node concept="3uibUv" id="1TU2MgQOqJO" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="1TU2MgQOqJP" role="10QFUP">
                          <ref role="3cqZAo" node="1TU2MgQOqJz" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="1TU2MgQOqJQ" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="1TU2MgQOqJR" role="37wK5m" />
                      <node concept="Xl_RD" id="1TU2MgQOqJS" role="37wK5m">
                        <property role="Xl_RC" value="show:threatenedBy" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="1TU2MgQOqJT" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="PMmxH" id="5lPV9AggIAB" role="3EZMnx">
        <ref role="PMmxG" node="mz$RT1LK5U" resolve="ComputedMitigates" />
        <node concept="pkWqt" id="1TU2MgQOqO_" role="pqm2j">
          <node concept="3clFbS" id="1TU2MgQOqOA" role="2VODD2">
            <node concept="3cpWs8" id="1TU2MgQOqOB" role="3cqZAp">
              <node concept="3cpWsn" id="1TU2MgQOqOC" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="1TU2MgQOqOD" role="33vP2m">
                  <node concept="2YIFZM" id="1TU2MgQOqOE" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="1TU2MgQOqOF" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="1TU2MgQOqOG" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="1TU2MgQOqOH" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="1TU2MgQOqOI" role="3cqZAp">
              <node concept="22lmx$" id="1TU2MgQOqOJ" role="3cqZAk">
                <node concept="3fqX7Q" id="1TU2MgQOqOK" role="3uHU7B">
                  <node concept="1eOMI4" id="1TU2MgQOqOL" role="3fr31v">
                    <node concept="2ZW3vV" id="1TU2MgQOqOM" role="1eOMHV">
                      <node concept="37vLTw" id="1TU2MgQOqON" role="2ZW6bz">
                        <ref role="3cqZAo" node="1TU2MgQOqOC" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="1TU2MgQOqOO" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="1TU2MgQOqOP" role="3uHU7w">
                  <node concept="2OqwBi" id="1TU2MgQOqOQ" role="3uHU7B">
                    <node concept="1eOMI4" id="1TU2MgQOqOR" role="2Oq$k0">
                      <node concept="10QFUN" id="1TU2MgQOqOS" role="1eOMHV">
                        <node concept="3uibUv" id="1TU2MgQOqOT" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="1TU2MgQOqOU" role="10QFUP">
                          <ref role="3cqZAo" node="1TU2MgQOqOC" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="1TU2MgQOqOV" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="1TU2MgQOqOW" role="37wK5m" />
                      <node concept="Xl_RD" id="1TU2MgQOqOX" role="37wK5m">
                        <property role="Xl_RC" value="show:mitigates" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="1TU2MgQOqOY" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="5lPV9AggIAC" role="3EZMnx">
        <property role="3F0ifm" value="limits impact" />
        <node concept="pVoyu" id="5lPV9AggIAD" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="5lPV9AggIAE" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="5lPV9AggIAF" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3EZMnI" id="5lPV9AggIAG" role="3EZMnx">
        <node concept="l2Vlx" id="5lPV9AggIAJ" role="2iSdaV" />
        <node concept="3F2HdR" id="5lPV9AggIAK" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:1UaPSoZEfMF" resolve="limitsImpact" />
          <node concept="l2Vlx" id="5lPV9AggIAM" role="2czzBx" />
          <node concept="3F0ifn" id="5lPV9AggIAN" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="5lPV9AggIAO" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="5lPV9AggIAP" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="5lPV9AggIAQ" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="lj46D" id="5lPV9AggIAR" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pVoyu" id="3dYHC9qwiM4" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="3cLIQyvdxTI" role="3EZMnx">
        <property role="3F0ifm" value="limits likelihood" />
        <node concept="pVoyu" id="3cLIQyvdxTJ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3cLIQyvdxTK" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3cLIQyvdxTL" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
        <node concept="pkWqt" id="1TU2MgQOqTE" role="pqm2j">
          <node concept="3clFbS" id="1TU2MgQOqTF" role="2VODD2">
            <node concept="3cpWs8" id="1TU2MgQOqTG" role="3cqZAp">
              <node concept="3cpWsn" id="1TU2MgQOqTH" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="1TU2MgQOqTI" role="33vP2m">
                  <node concept="2YIFZM" id="1TU2MgQOqTJ" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="1TU2MgQOqTK" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="1TU2MgQOqTL" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="1TU2MgQOqTM" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="1TU2MgQOqTN" role="3cqZAp">
              <node concept="22lmx$" id="1TU2MgQOqTO" role="3cqZAk">
                <node concept="3fqX7Q" id="1TU2MgQOqTP" role="3uHU7B">
                  <node concept="1eOMI4" id="1TU2MgQOqTQ" role="3fr31v">
                    <node concept="2ZW3vV" id="1TU2MgQOqTR" role="1eOMHV">
                      <node concept="37vLTw" id="1TU2MgQOqTS" role="2ZW6bz">
                        <ref role="3cqZAo" node="1TU2MgQOqTH" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="1TU2MgQOqTT" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="1TU2MgQOqTU" role="3uHU7w">
                  <node concept="2OqwBi" id="1TU2MgQOqTV" role="3uHU7B">
                    <node concept="1eOMI4" id="1TU2MgQOqTW" role="2Oq$k0">
                      <node concept="10QFUN" id="1TU2MgQOqTX" role="1eOMHV">
                        <node concept="3uibUv" id="1TU2MgQOqTY" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="1TU2MgQOqTZ" role="10QFUP">
                          <ref role="3cqZAo" node="1TU2MgQOqTH" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="1TU2MgQOqU0" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="1TU2MgQOqU1" role="37wK5m" />
                      <node concept="Xl_RD" id="1TU2MgQOqU2" role="37wK5m">
                        <property role="Xl_RC" value="show:limitsLikelihood" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="1TU2MgQOqU3" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3EZMnI" id="3cLIQyvdxTz" role="3EZMnx">
        <node concept="l2Vlx" id="3cLIQyvdxT$" role="2iSdaV" />
        <node concept="3F2HdR" id="3cLIQyvdxT_" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:3cLIQyvdgOX" resolve="limitsLikelihood" />
          <node concept="l2Vlx" id="3cLIQyvdxTA" role="2czzBx" />
          <node concept="3F0ifn" id="3cLIQyvdxTB" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="3cLIQyvdxTC" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="3cLIQyvdxTD" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="3cLIQyvdxTE" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="lj46D" id="3cLIQyvdxTF" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pkWqt" id="1TU2MgQOqYJ" role="pqm2j">
          <node concept="3clFbS" id="1TU2MgQOqYK" role="2VODD2">
            <node concept="3cpWs8" id="1TU2MgQOqYL" role="3cqZAp">
              <node concept="3cpWsn" id="1TU2MgQOqYM" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="1TU2MgQOqYN" role="33vP2m">
                  <node concept="2YIFZM" id="1TU2MgQOqYO" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="1TU2MgQOqYP" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="1TU2MgQOqYQ" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="1TU2MgQOqYR" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="1TU2MgQOqYS" role="3cqZAp">
              <node concept="22lmx$" id="1TU2MgQOqYT" role="3cqZAk">
                <node concept="3fqX7Q" id="1TU2MgQOqYU" role="3uHU7B">
                  <node concept="1eOMI4" id="1TU2MgQOqYV" role="3fr31v">
                    <node concept="2ZW3vV" id="1TU2MgQOqYW" role="1eOMHV">
                      <node concept="37vLTw" id="1TU2MgQOqYX" role="2ZW6bz">
                        <ref role="3cqZAo" node="1TU2MgQOqYM" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="1TU2MgQOqYY" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="1TU2MgQOqYZ" role="3uHU7w">
                  <node concept="2OqwBi" id="1TU2MgQOqZ0" role="3uHU7B">
                    <node concept="1eOMI4" id="1TU2MgQOqZ1" role="2Oq$k0">
                      <node concept="10QFUN" id="1TU2MgQOqZ2" role="1eOMHV">
                        <node concept="3uibUv" id="1TU2MgQOqZ3" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="1TU2MgQOqZ4" role="10QFUP">
                          <ref role="3cqZAo" node="1TU2MgQOqYM" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="1TU2MgQOqZ5" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="1TU2MgQOqZ6" role="37wK5m" />
                      <node concept="Xl_RD" id="1TU2MgQOqZ7" role="37wK5m">
                        <property role="Xl_RC" value="show:limitsLikelihood" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="1TU2MgQOqZ8" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="pVoyu" id="3dYHC9qwiM7" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="5lPV9AggIAS" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="5lPV9AggIAT" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJoG">
    <ref role="1XX52x" to="rih5:4P1t5ufdljW" resolve="Risk" />
    <node concept="3EZMnI" id="4k0ISXw$PWl" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXw$PWm" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXw$PWn" role="3EZMnx">
        <property role="3F0ifm" value="risk" />
        <node concept="Vb9p2" id="4k0ISXw$PWo" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXw$PWp" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="4k0ISXw$PWq" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="PMmxH" id="4k0ISXw$PWr" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXw$OXj" resolve="ComputedResult" />
      </node>
      <node concept="3F0ifn" id="4k0ISXw$PWs" role="3EZMnx">
        <property role="3F0ifm" value="scenario" />
        <node concept="pVoyu" id="4k0ISXw$PWt" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXw$PWu" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXw$PWv" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="4k0ISXw$PWw" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlle" resolve="scenario" />
        <node concept="1sVBvm" id="4k0ISXw$PWx" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXw$PWy" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXw$PWz" role="3EZMnx">
        <property role="3F0ifm" value="treatment" />
        <node concept="pVoyu" id="4k0ISXw$PW$" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXw$PW_" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXw$PWA" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F1sOY" id="4k0ISXw$PWB" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlld" resolve="treatment" />
      </node>
      <node concept="3F0ifn" id="4k0ISXw$PWC" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXw$PWD" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJp1">
    <ref role="1XX52x" to="rih5:4P1t5ufdljY" resolve="Goal" />
    <node concept="3EZMnI" id="4k0ISXwuJp2" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJp3" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwuJp4" role="3EZMnx">
        <property role="3F0ifm" value="goal" />
        <node concept="Vb9p2" id="4k0ISXwuJp5" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwuJp6" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="4k0ISXwuJp7" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="PMmxH" id="2uxdgB04GTl" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXw$OXj" resolve="ComputedResult" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJp8" role="3EZMnx">
        <property role="3F0ifm" value="risks" />
        <node concept="pVoyu" id="4k0ISXwuJp9" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwuJpa" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwuJpb" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="4k0ISXwuJpc" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlli" resolve="risks" />
        <node concept="l2Vlx" id="4k0ISXwuJpe" role="2czzBx" />
        <node concept="3F0ifn" id="4k0ISXwuJpf" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="4k0ISXwuJpg" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJph" role="3EZMnx">
        <property role="3F0ifm" value="requirements" />
        <node concept="pVoyu" id="4k0ISXwuJpi" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwuJpj" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwuJpk" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="4k0ISXwuJpl" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:4P1t5ufdllj" resolve="requirements" />
        <node concept="l2Vlx" id="4k0ISXwuJpn" role="2czzBx" />
        <node concept="3F0ifn" id="4k0ISXwuJpo" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="4k0ISXwuJpp" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJpq" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwuJpr" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJps">
    <ref role="1XX52x" to="rih5:4P1t5ufdljZ" resolve="Requirement" />
    <node concept="3EZMnI" id="4k0ISXwuJpt" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJpu" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwuJpv" role="3EZMnx">
        <property role="3F0ifm" value="requirement" />
        <node concept="Vb9p2" id="4k0ISXwuJpw" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwuJpx" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="4k0ISXwuJpy" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJpz" role="3EZMnx">
        <property role="3F0ifm" value="controls" />
        <node concept="pVoyu" id="4k0ISXwuJp$" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwuJp_" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwuJpA" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="4k0ISXwuJpB" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlll" resolve="controls" />
        <node concept="l2Vlx" id="4k0ISXwuJpD" role="2czzBx" />
        <node concept="3F0ifn" id="4k0ISXwuJpE" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="4k0ISXwuJpF" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJpG" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwuJpH" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJpI">
    <ref role="1XX52x" to="rih5:4P1t5ufdlk0" resolve="Claim" />
    <node concept="3EZMnI" id="4k0ISXwuJpJ" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJpK" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwuJpL" role="3EZMnx">
        <property role="3F0ifm" value="claim" />
        <node concept="Vb9p2" id="4k0ISXwuJpM" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwuJpN" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="4k0ISXwuJpO" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJpP" role="3EZMnx">
        <property role="3F0ifm" value="risks" />
        <node concept="pVoyu" id="4k0ISXwuJpQ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwuJpR" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwuJpS" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="4k0ISXwuJpT" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlln" resolve="risks" />
        <node concept="l2Vlx" id="4k0ISXwuJpV" role="2czzBx" />
        <node concept="3F0ifn" id="4k0ISXwuJpW" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="4k0ISXwuJpX" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJpY" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwuJpZ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJq0">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkj" resolve="ThreatClass" />
    <node concept="3EZMnI" id="4k0ISXwuJq1" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJq2" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwuJq3" role="3EZMnx">
        <property role="3F0ifm" value="threat class" />
        <node concept="Vb9p2" id="4k0ISXwuJq4" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwuJq5" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="4k0ISXwuJq6" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJq7" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwuJq8" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJq9">
    <property role="TrG5h" value="LikelihoodFactor_Editor" />
    <ref role="1XX52x" to="rih5:4P1t5ufdlk5" resolve="LikelihoodFactor" />
    <node concept="3EZMnI" id="4k0ISXwxKl5" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwxKl6" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwxKl7" role="3EZMnx">
        <property role="3F0ifm" value="likelihood factor" />
        <node concept="Vb9p2" id="4k0ISXwxKl8" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwxKl9" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="4k0ISXwxKla" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKlb" role="3EZMnx">
        <property role="3F0ifm" value="levels" />
        <node concept="pVoyu" id="4k0ISXwxKlc" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKld" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKle" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwxKlf" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwxKli" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwxKlj" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdllw" resolve="levels" />
          <node concept="l2Vlx" id="4k0ISXwxKll" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwxKlm" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwxKln" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwxKlo" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="4k0ISXwxKlp" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="lj46D" id="4k0ISXwxKlq" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pVoyu" id="3dYHC9qwiLY" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKlr" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwxKls" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJqu">
    <property role="TrG5h" value="LikelihoodFactorLevel_Editor" />
    <ref role="1XX52x" to="rih5:4P1t5ufdlk6" resolve="LikelihoodFactorLevel" />
    <node concept="3EZMnI" id="4k0ISXwuJqv" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJqw" role="2iSdaV" />
      <node concept="3F0A7n" id="4k0ISXwuJqx" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="4k0ISXwuJqy" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJqz" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlly" resolve="value" />
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJq$" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
        <node concept="Vb9p2" id="4k0ISXwuJq_" role="3F10Kt">
          <property role="Vbekb" value="g1_kEg4/ITALIC" />
        </node>
        <node concept="VechU" id="4k0ISXwuJqA" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJqD">
    <ref role="1XX52x" to="rih5:4P1t5ufdlk1" resolve="ImpactClass" />
    <node concept="3EZMnI" id="4k0ISXwxKlv" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwxKlw" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwxKlx" role="3EZMnx">
        <property role="3F0ifm" value="impact class" />
        <node concept="Vb9p2" id="4k0ISXwxKly" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwxKlz" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="4k0ISXwxKl$" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKl_" role="3EZMnx">
        <property role="3F0ifm" value="levels" />
        <node concept="pVoyu" id="4k0ISXwxKlA" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKlB" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKlC" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwxKlD" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwxKlG" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwxKlH" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdllp" resolve="levels" />
          <node concept="l2Vlx" id="4k0ISXwxKlJ" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwxKlK" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwxKlL" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwxKlM" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="4k0ISXwxKlN" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="lj46D" id="4k0ISXwxKlO" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pVoyu" id="3dYHC9qwiLV" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKlP" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwxKlQ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJqY">
    <ref role="1XX52x" to="rih5:4P1t5ufdlk2" resolve="ImpactLevel" />
    <node concept="3EZMnI" id="4k0ISXwuJqZ" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJr0" role="2iSdaV" />
      <node concept="3F0A7n" id="4k0ISXwuJr1" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="4k0ISXwuJr2" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJr3" role="3EZMnx">
        <property role="3F0ifm" value="→" />
        <node concept="VechU" id="4k0ISXwuJr4" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="4k0ISXwuJr5" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdllr" resolve="rating" />
        <node concept="1sVBvm" id="4k0ISXwuJr6" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJr7" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJr8" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
        <node concept="Vb9p2" id="4k0ISXwuJr9" role="3F10Kt">
          <property role="Vbekb" value="g1_kEg4/ITALIC" />
        </node>
        <node concept="VechU" id="4k0ISXwuJra" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJrb">
    <ref role="1XX52x" to="rih5:4P1t5ufdlk3" resolve="ImpactScale" />
    <node concept="3EZMnI" id="4k0ISXwzeh$" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwzeh_" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwzehA" role="3EZMnx">
        <property role="3F0ifm" value="impact scale" />
        <node concept="Vb9p2" id="4k0ISXwzehB" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwzehC" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwzehD" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwzehG" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwzehH" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdllt" resolve="levels" />
          <node concept="l2Vlx" id="4k0ISXwzehJ" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwzehK" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwzehL" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwzehM" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="pVoyu" id="4k0ISXwzehN" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwzehO" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwzehP" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwzehQ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJrr">
    <ref role="1XX52x" to="rih5:4P1t5ufdlk4" resolve="ImpactScaleLevel" />
    <node concept="3EZMnI" id="4k0ISXwuJrs" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJrt" role="2iSdaV" />
      <node concept="3F0A7n" id="4k0ISXwuJru" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="4k0ISXwuJrv" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJrw" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
        <node concept="Vb9p2" id="4k0ISXwuJrx" role="3F10Kt">
          <property role="Vbekb" value="g1_kEg4/ITALIC" />
        </node>
        <node concept="VechU" id="4k0ISXwuJry" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3EZMnI" id="7PU2AjVZ_Vz" role="3EZMnx">
        <node concept="VPM3Z" id="7PU2AjVZ_V$" role="3F10Kt" />
        <node concept="2iRfu4" id="7PU2AjVZ_VA" role="2iSdaV" />
        <node concept="pkWqt" id="7PU2AjVZ_VB" role="pqm2j">
          <node concept="3clFbS" id="7PU2AjVZ_VC" role="2VODD2">
            <node concept="3cpWs8" id="7PU2AjVZ_VD" role="3cqZAp">
              <node concept="3cpWsn" id="7PU2AjVZ_VE" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="7PU2AjVZ_VF" role="33vP2m">
                  <node concept="2YIFZM" id="7PU2AjVZ_VG" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="7PU2AjVZ_VH" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="7PU2AjVZ_VI" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="7PU2AjVZ_VJ" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="7PU2AjVZ_VK" role="3cqZAp">
              <node concept="22lmx$" id="7PU2AjVZ_VL" role="3cqZAk">
                <node concept="3fqX7Q" id="7PU2AjVZ_VM" role="3uHU7B">
                  <node concept="1eOMI4" id="7PU2AjVZ_VN" role="3fr31v">
                    <node concept="2ZW3vV" id="7PU2AjVZ_VO" role="1eOMHV">
                      <node concept="37vLTw" id="7PU2AjVZ_VP" role="2ZW6bz">
                        <ref role="3cqZAo" node="7PU2AjVZ_VE" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="7PU2AjVZ_VQ" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="7PU2AjVZ_VR" role="3uHU7w">
                  <node concept="2OqwBi" id="7PU2AjVZ_VS" role="3uHU7B">
                    <node concept="1eOMI4" id="7PU2AjVZ_VT" role="2Oq$k0">
                      <node concept="10QFUN" id="7PU2AjVZ_VU" role="1eOMHV">
                        <node concept="3uibUv" id="7PU2AjVZ_VV" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="7PU2AjVZ_VW" role="10QFUP">
                          <ref role="3cqZAo" node="7PU2AjVZ_VE" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="7PU2AjVZ_VX" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="7PU2AjVZ_VY" role="37wK5m" />
                      <node concept="Xl_RD" id="7PU2AjVZ_VZ" role="37wK5m">
                        <property role="Xl_RC" value="show:value" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="7PU2AjVZ_W0" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3F0ifn" id="7PU2AjVZ_W1" role="3EZMnx">
          <property role="3F0ifm" value="value" />
          <node concept="VechU" id="7PU2AjVZ_W2" role="3F10Kt">
            <property role="Vb096" value="fLJRk5_/gray" />
          </node>
        </node>
        <node concept="3F0A7n" id="7PU2AjVZ_W3" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:7PU2AjVZkPu" resolve="value" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJrz">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkf" resolve="LikelihoodScale" />
    <node concept="3EZMnI" id="4k0ISXwzehT" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwzehU" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwzehV" role="3EZMnx">
        <property role="3F0ifm" value="likelihood scale" />
        <node concept="Vb9p2" id="4k0ISXwzehW" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwzehX" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0ifn" id="4i9vCyoITkO" role="3EZMnx">
        <property role="3F0ifm" value="factors" />
        <node concept="pVoyu" id="4i9vCyoITkP" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4i9vCyoITkQ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4i9vCyoITkR" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="4i9vCyoITkU" role="3EZMnx">
        <property role="2czwfO" value=", " />
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4i9vCyoITkB" resolve="factors" />
        <node concept="l2Vlx" id="4i9vCyoITkW" role="2czzBx" />
      </node>
      <node concept="3EZMnI" id="4k0ISXwzehY" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwzei1" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwzei2" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdllM" resolve="levels" />
          <node concept="l2Vlx" id="4k0ISXwzei4" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwzei5" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwzei6" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwzei7" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="pVoyu" id="4k0ISXwzei8" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwzei9" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwzeia" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwzeib" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJrN">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkg" resolve="LikelihoodLevel" />
    <node concept="3EZMnI" id="4k0ISXwuJrO" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJrP" role="2iSdaV" />
      <node concept="3F0A7n" id="4k0ISXwuJrQ" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="4k0ISXwuJrR" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJrS" role="3EZMnx">
        <property role="3F0ifm" value="from score" />
        <node concept="VechU" id="4k0ISXwuJrT" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJrU" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdllO" resolve="minScore" />
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJrV" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
        <node concept="Vb9p2" id="4k0ISXwuJrW" role="3F10Kt">
          <property role="Vbekb" value="g1_kEg4/ITALIC" />
        </node>
        <node concept="VechU" id="4k0ISXwuJrX" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3EZMnI" id="7PU2AjVZBCG" role="3EZMnx">
        <node concept="VPM3Z" id="7PU2AjVZBCH" role="3F10Kt" />
        <node concept="2iRfu4" id="7PU2AjVZBCJ" role="2iSdaV" />
        <node concept="pkWqt" id="7PU2AjVZBCK" role="pqm2j">
          <node concept="3clFbS" id="7PU2AjVZBCL" role="2VODD2">
            <node concept="3cpWs8" id="7PU2AjVZBCM" role="3cqZAp">
              <node concept="3cpWsn" id="7PU2AjVZBCN" role="3cpWs9">
                <property role="OYnhT" value="local variable" />
                <property role="TrG5h" value="values" />
                <property role="2Lvdk3" value="values" />
                <node concept="2OqwBi" id="7PU2AjVZBCO" role="33vP2m">
                  <node concept="2YIFZM" id="7PU2AjVZBCP" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="7PU2AjVZBCQ" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="7PU2AjVZBCR" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.values" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="7PU2AjVZBCS" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="7PU2AjVZBCT" role="3cqZAp">
              <node concept="22lmx$" id="7PU2AjVZBCU" role="3cqZAk">
                <node concept="3fqX7Q" id="7PU2AjVZBCV" role="3uHU7B">
                  <node concept="1eOMI4" id="7PU2AjVZBCW" role="3fr31v">
                    <node concept="2ZW3vV" id="7PU2AjVZBCX" role="1eOMHV">
                      <node concept="37vLTw" id="7PU2AjVZBCY" role="2ZW6bz">
                        <ref role="3cqZAo" node="7PU2AjVZBCN" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="7PU2AjVZBCZ" role="2ZW6by">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3y3z36" id="7PU2AjVZBD0" role="3uHU7w">
                  <node concept="2OqwBi" id="7PU2AjVZBD1" role="3uHU7B">
                    <node concept="1eOMI4" id="7PU2AjVZBD2" role="2Oq$k0">
                      <node concept="10QFUN" id="7PU2AjVZBD3" role="1eOMHV">
                        <node concept="3uibUv" id="7PU2AjVZBD4" role="10QFUM">
                          <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                        </node>
                        <node concept="37vLTw" id="7PU2AjVZBD5" role="10QFUP">
                          <ref role="3cqZAo" node="7PU2AjVZBCN" resolve="values" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="7PU2AjVZBD6" role="2OqNvi">
                      <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                      <node concept="pncrf" id="7PU2AjVZBD7" role="37wK5m" />
                      <node concept="Xl_RD" id="7PU2AjVZBD8" role="37wK5m">
                        <property role="Xl_RC" value="show:value" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="7PU2AjVZBD9" role="3uHU7w" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3F0ifn" id="7PU2AjVZBDa" role="3EZMnx">
          <property role="3F0ifm" value="value" />
          <node concept="VechU" id="7PU2AjVZBDb" role="3F10Kt">
            <property role="Vb096" value="fLJRk5_/gray" />
          </node>
        </node>
        <node concept="3F0A7n" id="7PU2AjVZBDc" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:7PU2AjVZkPx" resolve="value" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJrY">
    <property role="TrG5h" value="RiskMatrix_Editor" />
    <ref role="1XX52x" to="rih5:4P1t5ufdlkh" resolve="RiskMatrix" />
    <node concept="3EZMnI" id="4i9vCyoLTHH" role="2wV5jI">
      <node concept="l2Vlx" id="4i9vCyoLTHI" role="2iSdaV" />
      <node concept="3F0ifn" id="4i9vCyoLTHJ" role="3EZMnx">
        <property role="3F0ifm" value="risk matrix" />
        <node concept="Vb9p2" id="4i9vCyoLTHK" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4i9vCyoLTHL" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0ifn" id="4i9vCyoLTHM" role="3EZMnx">
        <property role="3F0ifm" value="the risk level for each overall impact and likelihood level, looked up in this table (cells are edited in the Inspector)" />
        <node concept="pVoyu" id="4i9vCyoLTHN" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4i9vCyoLTHO" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4i9vCyoLTHP" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3gTLQM" id="37w12BAYuKI" role="3EZMnx">
        <node concept="pVoyu" id="37w12BAYuKJ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="37w12BAYuKK" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="3Fmcul" id="37w12BAYuKL" role="3FoqZy">
          <node concept="3clFbS" id="37w12BAYuKM" role="2VODD2">
            <node concept="3cpWs8" id="37w12BAYuKN" role="3cqZAp">
              <node concept="3cpWsn" id="37w12BAYuKO" role="3cpWs9">
                <property role="TrG5h" value="actions" />
                <node concept="3uibUv" id="37w12BAYuKP" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
                <node concept="2OqwBi" id="37w12BAYuKQ" role="33vP2m">
                  <node concept="2YIFZM" id="37w12BAYuKR" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="37w12BAYuKS" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="37w12BAYuKT" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.actions" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="37w12BAYuKU" role="3cqZAp">
              <node concept="2ZW3vV" id="37w12BAYuKV" role="3clFbw">
                <node concept="37vLTw" id="37w12BAYuKW" role="2ZW6bz">
                  <ref role="3cqZAo" node="37w12BAYuKO" resolve="actions" />
                </node>
                <node concept="3uibUv" id="37w12BAYuKX" role="2ZW6by">
                  <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                </node>
              </node>
              <node concept="3clFbS" id="37w12BAYuKY" role="3clFbx">
                <node concept="3cpWs8" id="37w12BAYuKZ" role="3cqZAp">
                  <node concept="3cpWsn" id="37w12BAYuL0" role="3cpWs9">
                    <property role="TrG5h" value="view" />
                    <node concept="3uibUv" id="37w12BAYuL1" role="1tU5fm">
                      <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                    </node>
                    <node concept="2OqwBi" id="37w12BAYuL2" role="33vP2m">
                      <node concept="1eOMI4" id="37w12BAYuL3" role="2Oq$k0">
                        <node concept="10QFUN" id="37w12BAYuL4" role="1eOMHV">
                          <node concept="37vLTw" id="37w12BAYuL5" role="10QFUP">
                            <ref role="3cqZAo" node="37w12BAYuKO" resolve="actions" />
                          </node>
                          <node concept="3uibUv" id="37w12BAYuL6" role="10QFUM">
                            <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                          </node>
                        </node>
                      </node>
                      <node concept="liA8E" id="37w12BAYuL7" role="2OqNvi">
                        <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                        <node concept="pncrf" id="37w12BAYuL8" role="37wK5m" />
                        <node concept="Xl_RD" id="37w12BAYuL9" role="37wK5m">
                          <property role="Xl_RC" value="riskMatrixView" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbJ" id="37w12BAYuLa" role="3cqZAp">
                  <node concept="2ZW3vV" id="37w12BAYuLb" role="3clFbw">
                    <node concept="37vLTw" id="37w12BAYuLc" role="2ZW6bz">
                      <ref role="3cqZAo" node="37w12BAYuL0" resolve="view" />
                    </node>
                    <node concept="3uibUv" id="37w12BAYuLd" role="2ZW6by">
                      <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                    </node>
                  </node>
                  <node concept="3clFbS" id="37w12BAYuLe" role="3clFbx">
                    <node concept="3cpWs6" id="37w12BAYuLf" role="3cqZAp">
                      <node concept="10QFUN" id="37w12BAYuLg" role="3cqZAk">
                        <node concept="37vLTw" id="37w12BAYuLh" role="10QFUP">
                          <ref role="3cqZAo" node="37w12BAYuL0" resolve="view" />
                        </node>
                        <node concept="3uibUv" id="37w12BAYuLi" role="10QFUM">
                          <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="37w12BAYuLj" role="3cqZAp">
              <node concept="2ShNRf" id="37w12BAYuLk" role="3cqZAk">
                <node concept="1pGfFk" id="37w12BAYuLl" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;()" resolve="JPanel" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="3EZMnI" id="37w12BAYuLu" role="6VMZX">
      <node concept="l2Vlx" id="37w12BAYuLv" role="2iSdaV" />
      <node concept="3F0ifn" id="37w12BAYuLw" role="3EZMnx">
        <property role="3F0ifm" value="cells: overall impact, then each likelihood level with its risk level" />
        <node concept="VechU" id="37w12BAYuLx" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="4i9vCyoLTHQ" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4i9vCyoKsGF" resolve="rows" />
        <node concept="2EHx9g" id="4i9vCyoLTHS" role="2czzBx" />
        <node concept="pVoyu" id="4i9vCyoLTHT" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4i9vCyoLTHU" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJst">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkd" resolve="PropagationOperations" />
    <node concept="3EZMnI" id="4k0ISXwzeiz" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwzei$" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwzei_" role="3EZMnx">
        <property role="3F0ifm" value="propagation operations" />
        <node concept="Vb9p2" id="4k0ISXwzeiA" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwzeiB" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwzeiC" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwzeiF" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwzeiG" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdllI" resolve="operations" />
          <node concept="l2Vlx" id="4k0ISXwzeiI" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwzeiJ" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwzeiK" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwzeiL" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="pVoyu" id="4k0ISXwzeiM" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwzeiN" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwzeiO" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwzeiP" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJsH">
    <ref role="1XX52x" to="rih5:4P1t5ufdlke" resolve="PropagationOperation" />
    <node concept="3EZMnI" id="4k0ISXwuJsI" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJsJ" role="2iSdaV" />
      <node concept="3F0A7n" id="4k0ISXwuJsK" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="4k0ISXwuJsL" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJsM" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdllK" resolve="combine" />
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJsN" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
        <node concept="Vb9p2" id="4k0ISXwuJsO" role="3F10Kt">
          <property role="Vbekb" value="g1_kEg4/ITALIC" />
        </node>
        <node concept="VechU" id="4k0ISXwuJsP" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJsQ">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkb" resolve="SecurityProperties" />
    <node concept="3EZMnI" id="4k0ISXwzeiS" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwzeiT" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwzeiU" role="3EZMnx">
        <property role="3F0ifm" value="security properties" />
        <node concept="Vb9p2" id="4k0ISXwzeiV" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwzeiW" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwzeiX" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwzej0" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwzej1" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdllF" resolve="properties" />
          <node concept="l2Vlx" id="4k0ISXwzej3" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwzej4" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwzej5" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwzej6" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="pVoyu" id="4k0ISXwzej7" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwzej8" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwzej9" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwzeja" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJt6">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkc" resolve="SecurityProperty" />
    <node concept="3EZMnI" id="4k0ISXwuJt7" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJt8" role="2iSdaV" />
      <node concept="3F0A7n" id="4k0ISXwuJt9" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="4k0ISXwuJta" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJtb" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
        <node concept="Vb9p2" id="4k0ISXwuJtc" role="3F10Kt">
          <property role="Vbekb" value="g1_kEg4/ITALIC" />
        </node>
        <node concept="VechU" id="4k0ISXwuJtd" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJte">
    <ref role="1XX52x" to="rih5:4P1t5ufdlk7" resolve="Roles" />
    <node concept="3EZMnI" id="4k0ISXwzejd" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwzeje" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwzejf" role="3EZMnx">
        <property role="3F0ifm" value="roles" />
        <node concept="Vb9p2" id="4k0ISXwzejg" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwzejh" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwzeji" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwzejl" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwzejm" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdll$" resolve="roles" />
          <node concept="l2Vlx" id="4k0ISXwzejo" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwzejp" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwzejq" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwzejr" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="pVoyu" id="4k0ISXwzejs" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwzejt" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwzeju" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwzejv" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJtu">
    <ref role="1XX52x" to="rih5:4P1t5ufdlk8" resolve="Role" />
    <node concept="3EZMnI" id="4k0ISXwuJtv" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJtw" role="2iSdaV" />
      <node concept="3F0A7n" id="4k0ISXwuJtx" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="4k0ISXwuJty" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJtz" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
        <node concept="Vb9p2" id="4k0ISXwuJt$" role="3F10Kt">
          <property role="Vbekb" value="g1_kEg4/ITALIC" />
        </node>
        <node concept="VechU" id="4k0ISXwuJt_" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJtA" role="3EZMnx">
        <property role="3F0ifm" value="required for closing" />
        <node concept="VechU" id="4k0ISXwuJtB" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJtC" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdllA" resolve="requiredForClosing" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJtD">
    <ref role="1XX52x" to="rih5:4P1t5ufdlk9" resolve="TreatmentOptions" />
    <node concept="3EZMnI" id="4k0ISXwzejy" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwzejz" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwzej$" role="3EZMnx">
        <property role="3F0ifm" value="treatment options" />
        <node concept="Vb9p2" id="4k0ISXwzej_" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwzejA" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwzejB" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwzejE" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwzejF" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdllC" resolve="options" />
          <node concept="l2Vlx" id="4k0ISXwzejH" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwzejI" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwzejJ" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwzejK" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="pVoyu" id="4k0ISXwzejL" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwzejM" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwzejN" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwzejO" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJtV">
    <ref role="1XX52x" to="rih5:4P1t5ufdlka" resolve="TreatmentOption" />
    <node concept="3EZMnI" id="4k0ISXwuJtW" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJtX" role="2iSdaV" />
      <node concept="3F0A7n" id="4k0ISXwuJtY" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="4k0ISXwuJtZ" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJu0" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
        <node concept="Vb9p2" id="4k0ISXwuJu1" role="3F10Kt">
          <property role="Vbekb" value="g1_kEg4/ITALIC" />
        </node>
        <node concept="VechU" id="4k0ISXwuJu2" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0ifn" id="yTHU0vV5Bm" role="3EZMnx">
        <property role="3F0ifm" value="stands for" />
        <node concept="VechU" id="yTHU0vV5Bn" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="yTHU0vV5Bq" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:yTHU0vUOyu" resolve="common" />
        <node concept="1sVBvm" id="yTHU0vV5Br" role="1sWHZn">
          <node concept="3F0A7n" id="yTHU0vV5Bs" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="1nk9htSGILF" role="3EZMnx">
        <property role="3F0ifm" value="expects planned control" />
        <node concept="VechU" id="1nk9htSGILG" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="1nk9htSGILJ" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:1nk9htSGtHp" resolve="expectsPlannedControl" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJu3">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkk" resolve="Iteration" />
    <node concept="3EZMnI" id="4k0ISXwxKoc" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwxKod" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwxKoe" role="3EZMnx">
        <property role="3F0ifm" value="iteration" />
        <node concept="Vb9p2" id="4k0ISXwxKof" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwxKog" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwxKoh" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdllW" resolve="title" />
        <node concept="Vb9p2" id="4k0ISXwxKoi" role="3F10Kt">
          <property role="Vbekb" value="g1_kEg4/ITALIC" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKoj" role="3EZMnx">
        <property role="3F0ifm" value="model" />
        <node concept="pVoyu" id="4k0ISXwxKok" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKol" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKom" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwxKon" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdllX" resolve="model" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKoo" role="3EZMnx">
        <property role="3F0ifm" value="closed" />
        <node concept="pVoyu" id="4k0ISXwxKop" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKoq" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKor" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwxKos" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdllY" resolve="closed" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKot" role="3EZMnx">
        <property role="3F0ifm" value="closed by" />
        <node concept="pVoyu" id="4k0ISXwxKou" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKov" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKow" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwxKox" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdllZ" resolve="closedBy" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKoy" role="3EZMnx">
        <property role="3F0ifm" value="tool" />
        <node concept="pVoyu" id="4k0ISXwxKoz" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKo$" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKo_" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwxKoA" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlm0" resolve="tool" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKoB" role="3EZMnx">
        <property role="3F0ifm" value="approvals" />
        <node concept="pVoyu" id="4k0ISXwxKoC" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKoD" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKoE" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwxKoF" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwxKoI" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwxKoJ" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdlm1" resolve="approvals" />
          <node concept="l2Vlx" id="4k0ISXwxKoL" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwxKoM" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwxKoN" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwxKoO" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="4k0ISXwxKoP" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="lj46D" id="4k0ISXwxKoQ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pVoyu" id="3dYHC9qwiMa" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKoR" role="3EZMnx">
        <property role="3F0ifm" value="corrections" />
        <node concept="pVoyu" id="4k0ISXwxKoS" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKoT" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKoU" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwxKoV" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwxKoY" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwxKoZ" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdlm2" resolve="corrections" />
          <node concept="l2Vlx" id="4k0ISXwxKp1" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwxKp2" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwxKp3" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwxKp4" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="4k0ISXwxKp5" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="lj46D" id="4k0ISXwxKp6" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pVoyu" id="3dYHC9qwiMd" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKp7" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwxKp8" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJuT">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkl" resolve="Approval" />
    <node concept="3EZMnI" id="4k0ISXwuJuU" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJuV" role="2iSdaV" />
      <node concept="1iCGBv" id="4k0ISXwuJuW" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlm7" resolve="role" />
        <node concept="1sVBvm" id="4k0ISXwuJuX" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJuY" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="Vb9p2" id="4k0ISXwuJuZ" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJv0" role="3EZMnx">
        <property role="3F0ifm" value="by" />
        <node concept="VechU" id="4k0ISXwuJv1" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJv2" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlm4" resolve="by" />
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJv3" role="3EZMnx">
        <property role="3F0ifm" value="on" />
        <node concept="VechU" id="4k0ISXwuJv4" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJv5" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlm5" resolve="date" />
      </node>
      <node concept="3gTLQM" id="5a1sqSFFPh0" role="3EZMnx">
        <node concept="pVoyu" id="5a1sqSFFPh1" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="5a1sqSFFPh2" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="3Fmcul" id="5a1sqSFFPh3" role="3FoqZy">
          <node concept="3clFbS" id="5a1sqSFFYO$" role="2VODD2">
            <node concept="3cpWs8" id="5a1sqSFFYO3" role="3cqZAp">
              <node concept="3cpWsn" id="5a1sqSFFYO2" role="3cpWs9">
                <property role="TrG5h" value="actions" />
                <node concept="3uibUv" id="5a1sqSFFYO4" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
                <node concept="2OqwBi" id="5a1sqSFFYTM" role="33vP2m">
                  <node concept="2YIFZM" id="5a1sqSFFYP0" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="5a1sqSFFYTN" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="5a1sqSFFYTO" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.actions" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="5a1sqSFFYO8" role="3cqZAp">
              <node concept="2ZW3vV" id="5a1sqSFFYOb" role="3clFbw">
                <node concept="37vLTw" id="5a1sqSFFYO9" role="2ZW6bz">
                  <ref role="3cqZAo" node="5a1sqSFFYO2" resolve="actions" />
                </node>
                <node concept="3uibUv" id="5a1sqSFFYOa" role="2ZW6by">
                  <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                </node>
              </node>
              <node concept="3clFbS" id="5a1sqSFFYOd" role="3clFbx">
                <node concept="3cpWs8" id="5a1sqSFFYOf" role="3cqZAp">
                  <node concept="3cpWsn" id="5a1sqSFFYOe" role="3cpWs9">
                    <property role="TrG5h" value="view" />
                    <node concept="3uibUv" id="5a1sqSFFYOg" role="1tU5fm">
                      <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                    </node>
                    <node concept="2OqwBi" id="5a1sqSFFYPe" role="33vP2m">
                      <node concept="1eOMI4" id="5a1sqSFFYOl" role="2Oq$k0">
                        <node concept="10QFUN" id="5a1sqSFFYOi" role="1eOMHV">
                          <node concept="37vLTw" id="5a1sqSFFYOj" role="10QFUP">
                            <ref role="3cqZAo" node="5a1sqSFFYO2" resolve="actions" />
                          </node>
                          <node concept="3uibUv" id="5a1sqSFFYOk" role="10QFUM">
                            <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                          </node>
                        </node>
                      </node>
                      <node concept="liA8E" id="5a1sqSFFYPf" role="2OqNvi">
                        <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                        <node concept="pncrf" id="5a1sqSFFYPg" role="37wK5m" />
                        <node concept="Xl_RD" id="5a1sqSFFYPh" role="37wK5m">
                          <property role="Xl_RC" value="textView:comment" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbJ" id="5a1sqSFFYOo" role="3cqZAp">
                  <node concept="2ZW3vV" id="5a1sqSFFYOr" role="3clFbw">
                    <node concept="37vLTw" id="5a1sqSFFYOp" role="2ZW6bz">
                      <ref role="3cqZAo" node="5a1sqSFFYOe" resolve="view" />
                    </node>
                    <node concept="3uibUv" id="5a1sqSFFYOq" role="2ZW6by">
                      <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                    </node>
                  </node>
                  <node concept="3clFbS" id="5a1sqSFFYOt" role="3clFbx">
                    <node concept="3cpWs6" id="5a1sqSFFYOu" role="3cqZAp">
                      <node concept="10QFUN" id="5a1sqSFFYOv" role="3cqZAk">
                        <node concept="37vLTw" id="5a1sqSFFYOw" role="10QFUP">
                          <ref role="3cqZAo" node="5a1sqSFFYOe" resolve="view" />
                        </node>
                        <node concept="3uibUv" id="5a1sqSFFYOx" role="10QFUM">
                          <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="5a1sqSFFYOy" role="3cqZAp">
              <node concept="2ShNRf" id="5a1sqSFFYPi" role="3cqZAk">
                <node concept="1pGfFk" id="5a1sqSFFYPo" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;()" resolve="JPanel" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJva">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkm" resolve="Correction" />
    <node concept="3EZMnI" id="4k0ISXwuJvb" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJvc" role="2iSdaV" />
      <node concept="3F0A7n" id="4k0ISXwuJvd" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlm8" resolve="date" />
        <node concept="Vb9p2" id="4k0ISXwuJve" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3gTLQM" id="5a1sqSFFPh7" role="3EZMnx">
        <node concept="pVoyu" id="5a1sqSFFPh8" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="5a1sqSFFPh9" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="3Fmcul" id="5a1sqSFFPha" role="3FoqZy">
          <node concept="3clFbS" id="5a1sqSFFZC9" role="2VODD2">
            <node concept="3cpWs8" id="5a1sqSFFZBC" role="3cqZAp">
              <node concept="3cpWsn" id="5a1sqSFFZBB" role="3cpWs9">
                <property role="TrG5h" value="actions" />
                <node concept="3uibUv" id="5a1sqSFFZBD" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
                <node concept="2OqwBi" id="5a1sqSFFZHn" role="33vP2m">
                  <node concept="2YIFZM" id="5a1sqSFFZC_" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="5a1sqSFFZHo" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="5a1sqSFFZHp" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.actions" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="5a1sqSFFZBH" role="3cqZAp">
              <node concept="2ZW3vV" id="5a1sqSFFZBK" role="3clFbw">
                <node concept="37vLTw" id="5a1sqSFFZBI" role="2ZW6bz">
                  <ref role="3cqZAo" node="5a1sqSFFZBB" resolve="actions" />
                </node>
                <node concept="3uibUv" id="5a1sqSFFZBJ" role="2ZW6by">
                  <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                </node>
              </node>
              <node concept="3clFbS" id="5a1sqSFFZBM" role="3clFbx">
                <node concept="3cpWs8" id="5a1sqSFFZBO" role="3cqZAp">
                  <node concept="3cpWsn" id="5a1sqSFFZBN" role="3cpWs9">
                    <property role="TrG5h" value="view" />
                    <node concept="3uibUv" id="5a1sqSFFZBP" role="1tU5fm">
                      <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                    </node>
                    <node concept="2OqwBi" id="5a1sqSFFZCN" role="33vP2m">
                      <node concept="1eOMI4" id="5a1sqSFFZBU" role="2Oq$k0">
                        <node concept="10QFUN" id="5a1sqSFFZBR" role="1eOMHV">
                          <node concept="37vLTw" id="5a1sqSFFZBS" role="10QFUP">
                            <ref role="3cqZAo" node="5a1sqSFFZBB" resolve="actions" />
                          </node>
                          <node concept="3uibUv" id="5a1sqSFFZBT" role="10QFUM">
                            <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                          </node>
                        </node>
                      </node>
                      <node concept="liA8E" id="5a1sqSFFZCO" role="2OqNvi">
                        <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                        <node concept="pncrf" id="5a1sqSFFZCP" role="37wK5m" />
                        <node concept="Xl_RD" id="5a1sqSFFZCQ" role="37wK5m">
                          <property role="Xl_RC" value="textView:reason" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbJ" id="5a1sqSFFZBX" role="3cqZAp">
                  <node concept="2ZW3vV" id="5a1sqSFFZC0" role="3clFbw">
                    <node concept="37vLTw" id="5a1sqSFFZBY" role="2ZW6bz">
                      <ref role="3cqZAo" node="5a1sqSFFZBN" resolve="view" />
                    </node>
                    <node concept="3uibUv" id="5a1sqSFFZBZ" role="2ZW6by">
                      <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                    </node>
                  </node>
                  <node concept="3clFbS" id="5a1sqSFFZC2" role="3clFbx">
                    <node concept="3cpWs6" id="5a1sqSFFZC3" role="3cqZAp">
                      <node concept="10QFUN" id="5a1sqSFFZC4" role="3cqZAk">
                        <node concept="37vLTw" id="5a1sqSFFZC5" role="10QFUP">
                          <ref role="3cqZAo" node="5a1sqSFFZBN" resolve="view" />
                        </node>
                        <node concept="3uibUv" id="5a1sqSFFZC6" role="10QFUM">
                          <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="5a1sqSFFZC7" role="3cqZAp">
              <node concept="2ShNRf" id="5a1sqSFFZCR" role="3cqZAk">
                <node concept="1pGfFk" id="5a1sqSFFZCX" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;()" resolve="JPanel" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJvi">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkn" resolve="IterationResults" />
    <node concept="3EZMnI" id="4k0ISXwxKpb" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwxKpc" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXwxKpd" role="3EZMnx">
        <property role="3F0ifm" value="iteration results" />
        <node concept="Vb9p2" id="4k0ISXwxKpe" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXwxKpf" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKpg" role="3EZMnx">
        <property role="3F0ifm" value="damage scenarios" />
        <node concept="pVoyu" id="4k0ISXwxKph" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKpi" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKpj" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwxKpk" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwxKpn" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwxKpo" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdlma" resolve="consequences" />
          <node concept="l2Vlx" id="4k0ISXwxKpq" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwxKpr" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwxKps" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwxKpt" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="4k0ISXwxKpu" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="lj46D" id="4k0ISXwxKpv" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pVoyu" id="3dYHC9qwiMg" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKpw" role="3EZMnx">
        <property role="3F0ifm" value="attack steps" />
        <node concept="pVoyu" id="4k0ISXwxKpx" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKpy" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKpz" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwxKp$" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwxKpB" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwxKpC" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdlmb" resolve="attackSteps" />
          <node concept="l2Vlx" id="4k0ISXwxKpE" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwxKpF" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwxKpG" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwxKpH" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="4k0ISXwxKpI" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="lj46D" id="4k0ISXwxKpJ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pVoyu" id="3dYHC9qwiMj" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKpK" role="3EZMnx">
        <property role="3F0ifm" value="threat scenarios" />
        <node concept="pVoyu" id="4k0ISXwxKpL" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKpM" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKpN" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwxKpO" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwxKpR" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwxKpS" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdlmc" resolve="threatScenarios" />
          <node concept="l2Vlx" id="4k0ISXwxKpU" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwxKpV" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwxKpW" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwxKpX" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="4k0ISXwxKpY" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="lj46D" id="4k0ISXwxKpZ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pVoyu" id="3dYHC9qwiMm" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKq0" role="3EZMnx">
        <property role="3F0ifm" value="risks" />
        <node concept="pVoyu" id="4k0ISXwxKq1" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXwxKq2" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXwxKq3" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3EZMnI" id="4k0ISXwxKq4" role="3EZMnx">
        <node concept="l2Vlx" id="4k0ISXwxKq7" role="2iSdaV" />
        <node concept="3F2HdR" id="4k0ISXwxKq8" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:4P1t5ufdlmd" resolve="risks" />
          <node concept="l2Vlx" id="4k0ISXwxKqa" role="2czzBx" />
          <node concept="3F0ifn" id="4k0ISXwxKqb" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="4k0ISXwxKqc" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="4k0ISXwxKqd" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="4k0ISXwxKqe" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="lj46D" id="4k0ISXwxKqf" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pVoyu" id="3dYHC9qwiMp" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwxKqg" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="4k0ISXwxKqh" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJwa">
    <ref role="1XX52x" to="rih5:4P1t5ufdlko" resolve="ConsequenceResult" />
    <node concept="3EZMnI" id="4k0ISXwuJwb" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJwc" role="2iSdaV" />
      <node concept="1iCGBv" id="4k0ISXwuJwd" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmf" resolve="element" />
        <node concept="1sVBvm" id="4k0ISXwuJwe" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJwf" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJwg" role="3EZMnx">
        <property role="3F0ifm" value="→" />
        <node concept="VechU" id="4k0ISXwuJwh" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="4k0ISXwuJwi" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmg" resolve="impact" />
        <node concept="1sVBvm" id="4k0ISXwuJwj" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJwk" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="Vb9p2" id="4k0ISXwuJwl" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJwm">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkp" resolve="AttackStepResult" />
    <node concept="3EZMnI" id="4k0ISXwzejR" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwzejS" role="2iSdaV" />
      <node concept="1iCGBv" id="4k0ISXwzejT" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmj" resolve="element" />
        <node concept="1sVBvm" id="4k0ISXwzejU" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwzejV" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwzejW" role="3EZMnx">
        <property role="3F0ifm" value="→" />
        <node concept="VechU" id="4k0ISXwzejX" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="4k0ISXwzejY" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmk" resolve="feasibility" />
        <node concept="1sVBvm" id="4k0ISXwzejZ" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwzek0" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="Vb9p2" id="4k0ISXwzek1" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwzek2" role="3EZMnx">
        <property role="3F0ifm" value="attack potential" />
        <node concept="VechU" id="4k0ISXwzek3" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwzek4" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmi" resolve="attackPotential" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJw_">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkq" resolve="ThreatScenarioResult" />
    <node concept="3EZMnI" id="4k0ISXwuJwA" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJwB" role="2iSdaV" />
      <node concept="1iCGBv" id="4k0ISXwuJwC" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmm" resolve="element" />
        <node concept="1sVBvm" id="4k0ISXwuJwD" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJwE" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJwF" role="3EZMnx">
        <property role="3F0ifm" value="→" />
        <node concept="VechU" id="4k0ISXwuJwG" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="4k0ISXwuJwH" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmn" resolve="feasibility" />
        <node concept="1sVBvm" id="4k0ISXwuJwI" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJwJ" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="Vb9p2" id="4k0ISXwuJwK" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJwL">
    <ref role="1XX52x" to="rih5:4P1t5ufdlkr" resolve="RiskResult" />
    <node concept="3EZMnI" id="4k0ISXwuJwM" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXwuJwN" role="2iSdaV" />
      <node concept="1iCGBv" id="4k0ISXwuJwO" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmq" resolve="element" />
        <node concept="1sVBvm" id="4k0ISXwuJwP" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJwQ" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJwR" role="3EZMnx">
        <property role="3F0ifm" value="→" />
        <node concept="VechU" id="4k0ISXwuJwS" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="4k0ISXwuJwT" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmr" resolve="feasibility" />
        <node concept="1sVBvm" id="4k0ISXwuJwU" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJwV" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="1iCGBv" id="4k0ISXwuJwW" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlms" resolve="impact" />
        <node concept="1sVBvm" id="4k0ISXwuJwX" role="1sWHZn">
          <node concept="3F0A7n" id="4k0ISXwuJwY" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="4k0ISXwuJwZ" role="3EZMnx">
        <property role="3F0ifm" value="level" />
        <node concept="VechU" id="4k0ISXwuJx0" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="4k0ISXwuJx1" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmp" resolve="level" />
        <node concept="Vb9p2" id="4k0ISXwuJx2" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
    </node>
  </node>
  <node concept="PKFIW" id="4k0ISXw$OXj">
    <property role="TrG5h" value="ComputedResult" />
    <ref role="1XX52x" to="rih5:4P1t5ufdlks" resolve="IArqnElement" />
    <node concept="3EZMnI" id="4k0ISXw$OXk" role="2wV5jI">
      <node concept="l2Vlx" id="4k0ISXw$OXl" role="2iSdaV" />
      <node concept="3F0ifn" id="4k0ISXw$OXm" role="3EZMnx">
        <property role="3F0ifm" value="result" />
        <node concept="pVoyu" id="4k0ISXw$OXn" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4k0ISXw$OXo" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4k0ISXw$OXp" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1HlG4h" id="4k0ISXw$OXq" role="3EZMnx">
        <node concept="1HfYo3" id="4k0ISXw$OXr" role="1HlULh">
          <node concept="3TQlhw" id="4k0ISXw$OXs" role="1Hhtcw">
            <node concept="3clFbS" id="4k0ISXw$OXt" role="2VODD2">
              <node concept="3cpWs8" id="4k0ISXw$OX$" role="3cqZAp">
                <node concept="3cpWsn" id="4k0ISXw$OXz" role="3cpWs9">
                  <property role="TrG5h" value="values" />
                  <node concept="3uibUv" id="4k0ISXw$OX_" role="1tU5fm">
                    <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                  </node>
                  <node concept="2OqwBi" id="4k0ISXw$PdX" role="33vP2m">
                    <node concept="2YIFZM" id="4k0ISXw$P9g" role="2Oq$k0">
                      <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                      <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                    </node>
                    <node concept="liA8E" id="4k0ISXw$PdY" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                      <node concept="Xl_RD" id="4k0ISXw$PdZ" role="37wK5m">
                        <property role="Xl_RC" value="arqn.editor.values" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbJ" id="4k0ISXw$OXD" role="3cqZAp">
                <node concept="2ZW3vV" id="4k0ISXw$OXG" role="3clFbw">
                  <node concept="37vLTw" id="4k0ISXw$OXE" role="2ZW6bz">
                    <ref role="3cqZAo" node="4k0ISXw$OXz" resolve="values" />
                  </node>
                  <node concept="3uibUv" id="4k0ISXw$OXF" role="2ZW6by">
                    <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                  </node>
                </node>
                <node concept="3clFbS" id="4k0ISXw$OXI" role="3clFbx">
                  <node concept="3cpWs8" id="4k0ISXw$OXK" role="3cqZAp">
                    <node concept="3cpWsn" id="4k0ISXw$OXJ" role="3cpWs9">
                      <property role="TrG5h" value="text" />
                      <node concept="3uibUv" id="4k0ISXw$OXL" role="1tU5fm">
                        <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                      </node>
                      <node concept="2OqwBi" id="4k0ISXw$P9u" role="33vP2m">
                        <node concept="1eOMI4" id="4k0ISXw$OXQ" role="2Oq$k0">
                          <node concept="10QFUN" id="4k0ISXw$OXN" role="1eOMHV">
                            <node concept="37vLTw" id="4k0ISXw$OXO" role="10QFUP">
                              <ref role="3cqZAo" node="4k0ISXw$OXz" resolve="values" />
                            </node>
                            <node concept="3uibUv" id="4k0ISXw$OXP" role="10QFUM">
                              <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                            </node>
                          </node>
                        </node>
                        <node concept="liA8E" id="4k0ISXw$P9v" role="2OqNvi">
                          <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                          <node concept="pncrf" id="4k0ISXw$P9w" role="37wK5m" />
                          <node concept="Xl_RD" id="4k0ISXw$P9x" role="37wK5m">
                            <property role="Xl_RC" value="value" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbJ" id="4k0ISXw$OXT" role="3cqZAp">
                    <node concept="3y3z36" id="4k0ISXw$OXU" role="3clFbw">
                      <node concept="37vLTw" id="4k0ISXw$OXV" role="3uHU7B">
                        <ref role="3cqZAo" node="4k0ISXw$OXJ" resolve="text" />
                      </node>
                      <node concept="10Nm6u" id="4k0ISXw$OXW" role="3uHU7w" />
                    </node>
                    <node concept="3clFbS" id="4k0ISXw$OXY" role="3clFbx">
                      <node concept="3cpWs6" id="4k0ISXw$OXZ" role="3cqZAp">
                        <node concept="2OqwBi" id="4k0ISXw$Pe9" role="3cqZAk">
                          <node concept="37vLTw" id="4k0ISXw$P9y" role="2Oq$k0">
                            <ref role="3cqZAo" node="4k0ISXw$OXJ" resolve="text" />
                          </node>
                          <node concept="liA8E" id="4k0ISXw$Pea" role="2OqNvi">
                            <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3cpWs6" id="4k0ISXw$OY1" role="3cqZAp">
                <node concept="Xl_RD" id="4k0ISXw$OY2" role="3cqZAk">
                  <property role="Xl_RC" value="" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="Vb9p2" id="4k0ISXw$OXu" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="4k0ISXw$OXv" role="3F10Kt">
          <property role="Vb096" value="g1_qRwE/darkGreen" />
        </node>
      </node>
    </node>
  </node>
  <node concept="PKFIW" id="mz$RT1LK5I">
    <property role="TrG5h" value="ComputedRating" />
    <ref role="1XX52x" to="rih5:4P1t5ufdlks" resolve="IArqnElement" />
    <node concept="3EZMnI" id="mz$RT1LK5J" role="2wV5jI">
      <node concept="l2Vlx" id="mz$RT1LK5K" role="2iSdaV" />
      <node concept="3F0ifn" id="mz$RT1LK5L" role="3EZMnx">
        <property role="3F0ifm" value="resulting rating" />
        <node concept="pVoyu" id="mz$RT1LK5M" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="mz$RT1LK5N" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="mz$RT1LK5O" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1HlG4h" id="mz$RT1LK5P" role="3EZMnx">
        <node concept="1HfYo3" id="mz$RT1LK5Q" role="1HlULh">
          <node concept="3TQlhw" id="mz$RT1LK5R" role="1Hhtcw">
            <node concept="3clFbS" id="mz$RT1LK5S" role="2VODD2">
              <node concept="3cpWs8" id="mz$RT1LTMU" role="3cqZAp">
                <node concept="3cpWsn" id="mz$RT1LTMT" role="3cpWs9">
                  <property role="TrG5h" value="values" />
                  <node concept="3uibUv" id="mz$RT1LTMV" role="1tU5fm">
                    <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                  </node>
                  <node concept="2OqwBi" id="mz$RT1LVwx" role="33vP2m">
                    <node concept="2YIFZM" id="mz$RT1LTNP" role="2Oq$k0">
                      <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                      <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                    </node>
                    <node concept="liA8E" id="mz$RT1LVwy" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                      <node concept="Xl_RD" id="mz$RT1LVwz" role="37wK5m">
                        <property role="Xl_RC" value="arqn.editor.values" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbJ" id="mz$RT1LTMZ" role="3cqZAp">
                <node concept="2ZW3vV" id="mz$RT1LTN2" role="3clFbw">
                  <node concept="37vLTw" id="mz$RT1LTN0" role="2ZW6bz">
                    <ref role="3cqZAo" node="mz$RT1LTMT" resolve="values" />
                  </node>
                  <node concept="3uibUv" id="mz$RT1LTN1" role="2ZW6by">
                    <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                  </node>
                </node>
                <node concept="3clFbS" id="mz$RT1LTN4" role="3clFbx">
                  <node concept="3cpWs8" id="mz$RT1LTN6" role="3cqZAp">
                    <node concept="3cpWsn" id="mz$RT1LTN5" role="3cpWs9">
                      <property role="TrG5h" value="text" />
                      <node concept="3uibUv" id="mz$RT1LTN7" role="1tU5fm">
                        <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                      </node>
                      <node concept="2OqwBi" id="mz$RT1LTO3" role="33vP2m">
                        <node concept="1eOMI4" id="mz$RT1LTNc" role="2Oq$k0">
                          <node concept="10QFUN" id="mz$RT1LTN9" role="1eOMHV">
                            <node concept="37vLTw" id="mz$RT1LTNa" role="10QFUP">
                              <ref role="3cqZAo" node="mz$RT1LTMT" resolve="values" />
                            </node>
                            <node concept="3uibUv" id="mz$RT1LTNb" role="10QFUM">
                              <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                            </node>
                          </node>
                        </node>
                        <node concept="liA8E" id="mz$RT1LTO4" role="2OqNvi">
                          <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                          <node concept="pncrf" id="mz$RT1LTO5" role="37wK5m" />
                          <node concept="Xl_RD" id="mz$RT1LTO6" role="37wK5m">
                            <property role="Xl_RC" value="rating" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbJ" id="mz$RT1LTNf" role="3cqZAp">
                    <node concept="3y3z36" id="mz$RT1LTNg" role="3clFbw">
                      <node concept="37vLTw" id="mz$RT1LTNh" role="3uHU7B">
                        <ref role="3cqZAo" node="mz$RT1LTN5" resolve="text" />
                      </node>
                      <node concept="10Nm6u" id="mz$RT1LTNi" role="3uHU7w" />
                    </node>
                    <node concept="3clFbS" id="mz$RT1LTNk" role="3clFbx">
                      <node concept="3cpWs6" id="mz$RT1LTNl" role="3cqZAp">
                        <node concept="2OqwBi" id="mz$RT1LVwH" role="3cqZAk">
                          <node concept="37vLTw" id="mz$RT1LTO7" role="2Oq$k0">
                            <ref role="3cqZAo" node="mz$RT1LTN5" resolve="text" />
                          </node>
                          <node concept="liA8E" id="mz$RT1LVwI" role="2OqNvi">
                            <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3cpWs6" id="mz$RT1LTNn" role="3cqZAp">
                <node concept="Xl_RD" id="mz$RT1LTNo" role="3cqZAk">
                  <property role="Xl_RC" value="" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="VechU" id="mz$RT1LK5T" role="3F10Kt">
          <property role="Vb096" value="g1_qRwE/darkGreen" />
        </node>
      </node>
    </node>
  </node>
  <node concept="PKFIW" id="mz$RT1LK5U">
    <property role="TrG5h" value="ComputedMitigates" />
    <ref role="1XX52x" to="rih5:4P1t5ufdlks" resolve="IArqnElement" />
    <node concept="3EZMnI" id="mz$RT1LK5V" role="2wV5jI">
      <node concept="l2Vlx" id="mz$RT1LK5W" role="2iSdaV" />
      <node concept="3F0ifn" id="mz$RT1LK5X" role="3EZMnx">
        <property role="3F0ifm" value="mitigates" />
        <node concept="pVoyu" id="mz$RT1LK5Y" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="mz$RT1LK5Z" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="mz$RT1LK60" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1HlG4h" id="mz$RT1LK61" role="3EZMnx">
        <node concept="1HfYo3" id="mz$RT1LK62" role="1HlULh">
          <node concept="3TQlhw" id="mz$RT1LK63" role="1Hhtcw">
            <node concept="3clFbS" id="mz$RT1LK64" role="2VODD2">
              <node concept="3cpWs8" id="mz$RT1LX4c" role="3cqZAp">
                <node concept="3cpWsn" id="mz$RT1LX4b" role="3cpWs9">
                  <property role="TrG5h" value="values" />
                  <node concept="3uibUv" id="mz$RT1LX4d" role="1tU5fm">
                    <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                  </node>
                  <node concept="2OqwBi" id="mz$RT1LX9P" role="33vP2m">
                    <node concept="2YIFZM" id="mz$RT1LX56" role="2Oq$k0">
                      <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                      <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                    </node>
                    <node concept="liA8E" id="mz$RT1LX9Q" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                      <node concept="Xl_RD" id="mz$RT1LX9R" role="37wK5m">
                        <property role="Xl_RC" value="arqn.editor.values" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbJ" id="mz$RT1LX4h" role="3cqZAp">
                <node concept="2ZW3vV" id="mz$RT1LX4k" role="3clFbw">
                  <node concept="37vLTw" id="mz$RT1LX4i" role="2ZW6bz">
                    <ref role="3cqZAo" node="mz$RT1LX4b" resolve="values" />
                  </node>
                  <node concept="3uibUv" id="mz$RT1LX4j" role="2ZW6by">
                    <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                  </node>
                </node>
                <node concept="3clFbS" id="mz$RT1LX4m" role="3clFbx">
                  <node concept="3cpWs8" id="mz$RT1LX4o" role="3cqZAp">
                    <node concept="3cpWsn" id="mz$RT1LX4n" role="3cpWs9">
                      <property role="TrG5h" value="text" />
                      <node concept="3uibUv" id="mz$RT1LX4p" role="1tU5fm">
                        <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                      </node>
                      <node concept="2OqwBi" id="mz$RT1LX5k" role="33vP2m">
                        <node concept="1eOMI4" id="mz$RT1LX4u" role="2Oq$k0">
                          <node concept="10QFUN" id="mz$RT1LX4r" role="1eOMHV">
                            <node concept="37vLTw" id="mz$RT1LX4s" role="10QFUP">
                              <ref role="3cqZAo" node="mz$RT1LX4b" resolve="values" />
                            </node>
                            <node concept="3uibUv" id="mz$RT1LX4t" role="10QFUM">
                              <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                            </node>
                          </node>
                        </node>
                        <node concept="liA8E" id="mz$RT1LX5l" role="2OqNvi">
                          <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                          <node concept="pncrf" id="mz$RT1LX5m" role="37wK5m" />
                          <node concept="Xl_RD" id="mz$RT1LX5n" role="37wK5m">
                            <property role="Xl_RC" value="mitigates" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbJ" id="mz$RT1LX4x" role="3cqZAp">
                    <node concept="3y3z36" id="mz$RT1LX4y" role="3clFbw">
                      <node concept="37vLTw" id="mz$RT1LX4z" role="3uHU7B">
                        <ref role="3cqZAo" node="mz$RT1LX4n" resolve="text" />
                      </node>
                      <node concept="10Nm6u" id="mz$RT1LX4$" role="3uHU7w" />
                    </node>
                    <node concept="3clFbS" id="mz$RT1LX4A" role="3clFbx">
                      <node concept="3cpWs6" id="mz$RT1LX4B" role="3cqZAp">
                        <node concept="2OqwBi" id="mz$RT1LXa1" role="3cqZAk">
                          <node concept="37vLTw" id="mz$RT1LX5o" role="2Oq$k0">
                            <ref role="3cqZAo" node="mz$RT1LX4n" resolve="text" />
                          </node>
                          <node concept="liA8E" id="mz$RT1LXa2" role="2OqNvi">
                            <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3cpWs6" id="mz$RT1LX4D" role="3cqZAp">
                <node concept="Xl_RD" id="mz$RT1LX4E" role="3cqZAk">
                  <property role="Xl_RC" value="" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="VechU" id="mz$RT1LK65" role="3F10Kt">
          <property role="Vb096" value="g1_qRwE/darkGreen" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="5lPV9AggIBF">
    <ref role="1XX52x" to="rih5:5lPV9Aggsdp" resolve="MitigationPropagation" />
    <node concept="3EZMnI" id="5lPV9AggIBG" role="2wV5jI">
      <node concept="l2Vlx" id="5lPV9AggIBH" role="2iSdaV" />
      <node concept="1iCGBv" id="5lPV9AggIBI" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:5lPV9Aggsdr" resolve="operation" />
        <node concept="1sVBvm" id="5lPV9AggIBJ" role="1sWHZn">
          <node concept="3F0A7n" id="5lPV9AggIBK" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="Vb9p2" id="5lPV9AggIBL" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0ifn" id="5lPV9AggIBM" role="3EZMnx">
        <property role="3F0ifm" value="(" />
      </node>
      <node concept="3F2HdR" id="5lPV9AggIBN" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:5lPV9Aggsdq" resolve="nodes" />
        <node concept="l2Vlx" id="5lPV9AggIBP" role="2czzBx" />
        <node concept="3F0ifn" id="5lPV9AggIBQ" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="5lPV9AggIBR" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="5lPV9AggIBS" role="3EZMnx">
        <property role="3F0ifm" value=")" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4i9vCyoITkI">
    <property role="TrG5h" value="LikelihoodFactorRef_Editor" />
    <ref role="1XX52x" to="rih5:4i9vCyoITkz" resolve="LikelihoodFactorRef" />
    <node concept="1iCGBv" id="4i9vCyoITkJ" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:4i9vCyoITk$" resolve="target" />
      <node concept="1sVBvm" id="4i9vCyoITkK" role="1sWHZn">
        <node concept="3F0A7n" id="4i9vCyoITkL" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4i9vCyoLTHX">
    <ref role="1XX52x" to="rih5:4i9vCyoKsGy" resolve="RiskMatrixRow" />
    <node concept="3EZMnI" id="4i9vCyoLTHY" role="2wV5jI">
      <node concept="2iRfu4" id="4i9vCyoLTHZ" role="2iSdaV" />
      <node concept="1iCGBv" id="4i9vCyoLTI0" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4i9vCyoKsGB" resolve="impact" />
        <node concept="1sVBvm" id="4i9vCyoLTI1" role="1sWHZn">
          <node concept="3F0A7n" id="4i9vCyoLTI2" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="Vb9p2" id="4i9vCyoLTI3" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0ifn" id="4i9vCyoLTI4" role="3EZMnx">
        <property role="3F0ifm" value="  " />
      </node>
      <node concept="3F2HdR" id="4i9vCyoLTI5" role="3EZMnx">
        <property role="2czwfO" value="  " />
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4i9vCyoKsGA" resolve="levels" />
        <node concept="2iRfu4" id="4i9vCyoLTI7" role="2czzBx" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4i9vCyoLTIa">
    <ref role="1XX52x" to="rih5:4i9vCyoKsGx" resolve="RiskMatrixCell" />
    <node concept="3EZMnI" id="4i9vCyoLTIb" role="2wV5jI">
      <node concept="2iRfu4" id="4i9vCyoLTIc" role="2iSdaV" />
      <node concept="1iCGBv" id="4i9vCyoLTId" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4i9vCyoKsG$" resolve="likelihood" />
        <node concept="1sVBvm" id="4i9vCyoLTIe" role="1sWHZn">
          <node concept="3F0A7n" id="4i9vCyoLTIf" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="VechU" id="4i9vCyoLTIg" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="7PU2AjVZ_Vr" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:7PU2AjVZkP$" resolve="level" />
        <node concept="1sVBvm" id="7PU2AjVZ_Vs" role="1sWHZn">
          <node concept="3F0A7n" id="7PU2AjVZ_Vt" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="Vb9p2" id="7PU2AjVZ_Vu" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
    </node>
  </node>
  <node concept="PKFIW" id="6vMimNYjYkB">
    <property role="TrG5h" value="ComputedBreakRating" />
    <ref role="1XX52x" to="rih5:4P1t5ufdlks" resolve="IArqnElement" />
    <node concept="3EZMnI" id="6vMimNYjYkC" role="2wV5jI">
      <node concept="l2Vlx" id="6vMimNYjYkD" role="2iSdaV" />
      <node concept="3F0ifn" id="6vMimNYjYkE" role="3EZMnx">
        <property role="3F0ifm" value="break rating" />
        <node concept="pVoyu" id="6vMimNYjYkF" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="6vMimNYjYkG" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="6vMimNYjYkH" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1HlG4h" id="6vMimNYjYkI" role="3EZMnx">
        <node concept="1HfYo3" id="6vMimNYjYkJ" role="1HlULh">
          <node concept="3TQlhw" id="6vMimNYjYkK" role="1Hhtcw">
            <node concept="3clFbS" id="6vMimNYjYkL" role="2VODD2">
              <node concept="3cpWs8" id="6vMimNYjYkM" role="3cqZAp">
                <node concept="3cpWsn" id="6vMimNYjYkN" role="3cpWs9">
                  <property role="TrG5h" value="values" />
                  <node concept="3uibUv" id="6vMimNYjYkO" role="1tU5fm">
                    <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                  </node>
                  <node concept="2OqwBi" id="6vMimNYjYkP" role="33vP2m">
                    <node concept="2YIFZM" id="6vMimNYjYkQ" role="2Oq$k0">
                      <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                      <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                    </node>
                    <node concept="liA8E" id="6vMimNYjYkR" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                      <node concept="Xl_RD" id="6vMimNYjYkS" role="37wK5m">
                        <property role="Xl_RC" value="arqn.editor.values" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbJ" id="6vMimNYjYkT" role="3cqZAp">
                <node concept="2ZW3vV" id="6vMimNYjYkU" role="3clFbw">
                  <node concept="37vLTw" id="6vMimNYjYkV" role="2ZW6bz">
                    <ref role="3cqZAo" node="6vMimNYjYkN" resolve="values" />
                  </node>
                  <node concept="3uibUv" id="6vMimNYjYkW" role="2ZW6by">
                    <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                  </node>
                </node>
                <node concept="3clFbS" id="6vMimNYjYkX" role="3clFbx">
                  <node concept="3cpWs8" id="6vMimNYjYkY" role="3cqZAp">
                    <node concept="3cpWsn" id="6vMimNYjYkZ" role="3cpWs9">
                      <property role="TrG5h" value="text" />
                      <node concept="3uibUv" id="6vMimNYjYl0" role="1tU5fm">
                        <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                      </node>
                      <node concept="2OqwBi" id="6vMimNYjYl1" role="33vP2m">
                        <node concept="1eOMI4" id="6vMimNYjYl2" role="2Oq$k0">
                          <node concept="10QFUN" id="6vMimNYjYl3" role="1eOMHV">
                            <node concept="37vLTw" id="6vMimNYjYl4" role="10QFUP">
                              <ref role="3cqZAo" node="6vMimNYjYkN" resolve="values" />
                            </node>
                            <node concept="3uibUv" id="6vMimNYjYl5" role="10QFUM">
                              <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                            </node>
                          </node>
                        </node>
                        <node concept="liA8E" id="6vMimNYjYl6" role="2OqNvi">
                          <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                          <node concept="pncrf" id="6vMimNYjYl7" role="37wK5m" />
                          <node concept="Xl_RD" id="6vMimNYjYl8" role="37wK5m">
                            <property role="Xl_RC" value="breakRating" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbJ" id="6vMimNYjYl9" role="3cqZAp">
                    <node concept="3y3z36" id="6vMimNYjYla" role="3clFbw">
                      <node concept="37vLTw" id="6vMimNYjYlb" role="3uHU7B">
                        <ref role="3cqZAo" node="6vMimNYjYkZ" resolve="text" />
                      </node>
                      <node concept="10Nm6u" id="6vMimNYjYlc" role="3uHU7w" />
                    </node>
                    <node concept="3clFbS" id="6vMimNYjYld" role="3clFbx">
                      <node concept="3cpWs6" id="6vMimNYjYle" role="3cqZAp">
                        <node concept="2OqwBi" id="6vMimNYjYlf" role="3cqZAk">
                          <node concept="37vLTw" id="6vMimNYjYlg" role="2Oq$k0">
                            <ref role="3cqZAo" node="6vMimNYjYkZ" resolve="text" />
                          </node>
                          <node concept="liA8E" id="6vMimNYjYlh" role="2OqNvi">
                            <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3cpWs6" id="6vMimNYjYli" role="3cqZAp">
                <node concept="Xl_RD" id="6vMimNYjYlj" role="3cqZAk">
                  <property role="Xl_RC" value="" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="VechU" id="6vMimNYjYlk" role="3F10Kt">
          <property role="Vb096" value="g1_qRwE/darkGreen" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="6vMimNYjYlS">
    <ref role="1XX52x" to="rih5:6vMimNYjOBy" resolve="ControlClass" />
    <node concept="3EZMnI" id="6vMimNYjYlT" role="2wV5jI">
      <node concept="l2Vlx" id="6vMimNYjYlU" role="2iSdaV" />
      <node concept="3F0ifn" id="6vMimNYjYlV" role="3EZMnx">
        <property role="3F0ifm" value="control class" />
        <node concept="Vb9p2" id="6vMimNYjYlW" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="6vMimNYjYlX" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="6vMimNYjYlY" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="6vMimNYjYm7" role="3EZMnx">
        <property role="3F0ifm" value="feasibility" />
        <node concept="pVoyu" id="6vMimNYjYm8" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="6vMimNYjYm9" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="6vMimNYjYma" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="6vMimNYjYmd" role="3EZMnx">
        <property role="2czwfO" value=" ·" />
        <ref role="1NtTu8" to="rih5:6vMimNYjOBz" resolve="feasibility" />
        <node concept="3F0ifn" id="6vMimNYjYmf" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="6vMimNYjYmg" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="l2Vlx" id="6vMimNYjYmh" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="6vMimNYjYlZ" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="6vMimNYjYm0" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="T6XkNXPeVd">
    <ref role="1XX52x" to="rih5:T6XkNXPeV5" resolve="ElementRef" />
    <node concept="1iCGBv" id="T6XkNXPeVe" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:T6XkNXPeV7" resolve="target" />
      <node concept="1sVBvm" id="T6XkNXPeVf" role="1sWHZn">
        <node concept="3F0A7n" id="T6XkNXPeVg" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="T6XkNXPvZt">
    <ref role="1XX52x" to="rih5:T6XkNXPeV6" resolve="Report" />
    <node concept="3EZMnI" id="T6XkNXPvZu" role="2wV5jI">
      <node concept="3F0ifn" id="T6XkNXPvZv" role="3EZMnx">
        <property role="3F0ifm" value="report" />
        <node concept="Vb9p2" id="T6XkNXPvZw" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="T6XkNXPvZx" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="T6XkNXPvZy" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="T6XkNXPvZC" role="3EZMnx">
        <property role="3F0ifm" value="content" />
        <node concept="pVoyu" id="T6XkNXPvZD" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="T6XkNXPvZE" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="T6XkNXPvZF" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="T6XkNXPvZG" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:3NVqU100EtE" resolve="content" />
        <node concept="3F0ifn" id="T6XkNXPvZH" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="T6XkNXPvZI" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="l2Vlx" id="T6XkNXPvZJ" role="2czzBx" />
        <node concept="pj6Ft" id="T6XkNXPvZK" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="T6XkNXPvZL" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pVoyu" id="T6XkNXPvZM" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="T6XkNXPvZN" role="3EZMnx">
        <node concept="pVoyu" id="T6XkNXPvZO" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="l2Vlx" id="T6XkNXPvZP" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="3NVqU100EtQ">
    <ref role="1XX52x" to="rih5:3NVqU100Etk" resolve="SystemDiagram" />
    <node concept="3EZMnI" id="3NVqU100EtR" role="2wV5jI">
      <node concept="3F0ifn" id="3NVqU100EtS" role="3EZMnx">
        <property role="3F0ifm" value="system diagram" />
        <node concept="Vb9p2" id="3NVqU100EtT" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="3NVqU100EtU" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="3NVqU100EtV" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="3NVqU100EtW" role="3EZMnx">
        <property role="3F0ifm" value="root" />
        <node concept="pVoyu" id="3NVqU100EtX" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3NVqU100EtY" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3NVqU100EtZ" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="3NVqU100Eu0" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:3NVqU100Ett" resolve="root" />
        <node concept="1sVBvm" id="3NVqU100Eu1" role="1sWHZn">
          <node concept="3F0A7n" id="3NVqU100Eu2" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="3V6KUF7Gh3y" role="3EZMnx">
        <property role="3F0ifm" value="view" />
        <node concept="pVoyu" id="3V6KUF7Gh3z" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3V6KUF7Gh3$" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3V6KUF7Gh3_" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="3V6KUF7Gh3O" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:3V6KUF7DBoj" resolve="view" />
      </node>
      <node concept="3F0ifn" id="3NVqU100Eu3" role="3EZMnx">
        <node concept="pVoyu" id="3NVqU100Eu4" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="l2Vlx" id="3NVqU100Eu5" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="3NVqU100Eu6">
    <ref role="1XX52x" to="rih5:3NVqU100Etm" resolve="TextBlock" />
    <node concept="3EZMnI" id="3NVqU100Eu7" role="2wV5jI">
      <node concept="3F0ifn" id="3NVqU100Eu8" role="3EZMnx">
        <property role="3F0ifm" value="text" />
        <node concept="Vb9p2" id="3NVqU100Eu9" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="3NVqU100Eua" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3gTLQM" id="3NVqU100Eub" role="3EZMnx">
        <node concept="pVoyu" id="3NVqU100Euc" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3NVqU100Eud" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="3Fmcul" id="3NVqU100Eue" role="3FoqZy">
          <node concept="3clFbS" id="3NVqU100VzN" role="2VODD2">
            <node concept="3cpWs8" id="3NVqU100Vzi" role="3cqZAp">
              <node concept="3cpWsn" id="3NVqU100Vzh" role="3cpWs9">
                <property role="TrG5h" value="actions" />
                <node concept="3uibUv" id="3NVqU100Vzj" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
                <node concept="2OqwBi" id="3NVqU1013Gx" role="33vP2m">
                  <node concept="2YIFZM" id="3NVqU100V$g" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="3NVqU1013Gy" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="3NVqU1013Gz" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.actions" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="3NVqU100Vzn" role="3cqZAp">
              <node concept="2ZW3vV" id="3NVqU100Vzq" role="3clFbw">
                <node concept="37vLTw" id="3NVqU100Vzo" role="2ZW6bz">
                  <ref role="3cqZAo" node="3NVqU100Vzh" resolve="actions" />
                </node>
                <node concept="3uibUv" id="3NVqU100Vzp" role="2ZW6by">
                  <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                </node>
              </node>
              <node concept="3clFbS" id="3NVqU100Vzs" role="3clFbx">
                <node concept="3cpWs8" id="3NVqU100Vzu" role="3cqZAp">
                  <node concept="3cpWsn" id="3NVqU100Vzt" role="3cpWs9">
                    <property role="TrG5h" value="view" />
                    <node concept="3uibUv" id="3NVqU100Vzv" role="1tU5fm">
                      <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                    </node>
                    <node concept="2OqwBi" id="3NVqU100V$u" role="33vP2m">
                      <node concept="1eOMI4" id="3NVqU100Vz$" role="2Oq$k0">
                        <node concept="10QFUN" id="3NVqU100Vzx" role="1eOMHV">
                          <node concept="37vLTw" id="3NVqU100Vzy" role="10QFUP">
                            <ref role="3cqZAo" node="3NVqU100Vzh" resolve="actions" />
                          </node>
                          <node concept="3uibUv" id="3NVqU100Vzz" role="10QFUM">
                            <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                          </node>
                        </node>
                      </node>
                      <node concept="liA8E" id="3NVqU100V$v" role="2OqNvi">
                        <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                        <node concept="pncrf" id="3NVqU100V$w" role="37wK5m" />
                        <node concept="Xl_RD" id="3NVqU100V$x" role="37wK5m">
                          <property role="Xl_RC" value="textView:text" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbJ" id="3NVqU100VzB" role="3cqZAp">
                  <node concept="2ZW3vV" id="3NVqU100VzE" role="3clFbw">
                    <node concept="37vLTw" id="3NVqU100VzC" role="2ZW6bz">
                      <ref role="3cqZAo" node="3NVqU100Vzt" resolve="view" />
                    </node>
                    <node concept="3uibUv" id="3NVqU100VzD" role="2ZW6by">
                      <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                    </node>
                  </node>
                  <node concept="3clFbS" id="3NVqU100VzG" role="3clFbx">
                    <node concept="3cpWs6" id="3NVqU100VzH" role="3cqZAp">
                      <node concept="10QFUN" id="3NVqU100VzI" role="3cqZAk">
                        <node concept="37vLTw" id="3NVqU100VzJ" role="10QFUP">
                          <ref role="3cqZAo" node="3NVqU100Vzt" resolve="view" />
                        </node>
                        <node concept="3uibUv" id="3NVqU100VzK" role="10QFUM">
                          <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="3NVqU100VzL" role="3cqZAp">
              <node concept="2ShNRf" id="3NVqU100V$y" role="3cqZAk">
                <node concept="1pGfFk" id="3NVqU1013C5" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;()" resolve="JPanel" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="l2Vlx" id="3NVqU100Eug" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="3NVqU100Euh">
    <ref role="1XX52x" to="rih5:3NVqU100Etn" resolve="ContentsBlock" />
    <node concept="3EZMnI" id="3NVqU100Eui" role="2wV5jI">
      <node concept="3F0ifn" id="3NVqU100Euj" role="3EZMnx">
        <property role="3F0ifm" value="contents" />
        <node concept="Vb9p2" id="3NVqU100Euk" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="3NVqU100Eul" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="l2Vlx" id="3NVqU100Eum" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="3NVqU100Eun">
    <ref role="1XX52x" to="rih5:3NVqU100Eto" resolve="TableBlock" />
    <node concept="3EZMnI" id="3NVqU100Euo" role="2wV5jI">
      <node concept="3F0ifn" id="3NVqU100Eup" role="3EZMnx">
        <property role="3F0ifm" value="table of" />
        <node concept="Vb9p2" id="3NVqU100Euq" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="3NVqU100Eur" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0A7n" id="3NVqU100Eus" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:3NVqU100Etw" resolve="of" />
      </node>
      <node concept="l2Vlx" id="3NVqU100Eut" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="3NVqU100Euu">
    <ref role="1XX52x" to="rih5:3NVqU100Etp" resolve="DiagramBlock" />
    <node concept="3EZMnI" id="3NVqU100Euv" role="2wV5jI">
      <node concept="3F0ifn" id="3NVqU100Euw" role="3EZMnx">
        <property role="3F0ifm" value="diagram" />
        <node concept="Vb9p2" id="3NVqU100Eux" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="3NVqU100Euy" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="1iCGBv" id="3NVqU100Euz" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:3NVqU100Etx" resolve="diagram" />
        <node concept="1sVBvm" id="3NVqU100Eu$" role="1sWHZn">
          <node concept="3F0A7n" id="3NVqU100Eu_" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="l2Vlx" id="3NVqU100EuA" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="3NVqU100EuB">
    <ref role="1XX52x" to="rih5:3NVqU100Etq" resolve="AttackTreeBlock" />
    <node concept="3EZMnI" id="3NVqU100EuC" role="2wV5jI">
      <node concept="3F0ifn" id="3NVqU100EuD" role="3EZMnx">
        <property role="3F0ifm" value="attack tree of" />
        <node concept="Vb9p2" id="3NVqU100EuE" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="3NVqU100EuF" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="1iCGBv" id="3NVqU100EuG" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:3NVqU100Ety" resolve="of" />
        <node concept="1sVBvm" id="3NVqU100EuH" role="1sWHZn">
          <node concept="3F0A7n" id="3NVqU100EuI" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="l2Vlx" id="3NVqU100EuJ" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="3NVqU100EuK">
    <ref role="1XX52x" to="rih5:3NVqU100Etr" resolve="RiskChartBlock" />
    <node concept="3EZMnI" id="3NVqU100EuL" role="2wV5jI">
      <node concept="3F0ifn" id="3NVqU100EuM" role="3EZMnx">
        <property role="3F0ifm" value="risk chart" />
        <node concept="Vb9p2" id="3NVqU100EuN" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="3NVqU100EuO" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="l2Vlx" id="3NVqU100EuP" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="3NVqU100EuQ">
    <ref role="1XX52x" to="rih5:3NVqU100Ets" resolve="DetailsBlock" />
    <node concept="3EZMnI" id="3NVqU100EuR" role="2wV5jI">
      <node concept="3F0ifn" id="3NVqU100EuS" role="3EZMnx">
        <property role="3F0ifm" value="details of" />
        <node concept="Vb9p2" id="3NVqU100EuT" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="3NVqU100EuU" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F2HdR" id="3NVqU100EuV" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:3NVqU100Etz" resolve="elements" />
        <node concept="3F0ifn" id="3NVqU100EuW" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="3NVqU100EuX" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="l2Vlx" id="3NVqU100EuY" role="2czzBx" />
      </node>
      <node concept="l2Vlx" id="3NVqU100EuZ" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="tmbqnt2CQJ">
    <ref role="1XX52x" to="rih5:tmbqnt023e" resolve="ComponentRef" />
    <node concept="1iCGBv" id="tmbqnt2CQK" role="2wV5jI">
      <ref role="1NtTu8" to="rih5:tmbqnt023g" resolve="target" />
      <node concept="1sVBvm" id="tmbqnt2CQL" role="1sWHZn">
        <node concept="3F0A7n" id="tmbqnt2CQM" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="3V43oOQMAUZ">
    <ref role="1XX52x" to="rih5:3V43oOQJVDv" resolve="ComponentTypes" />
    <node concept="3EZMnI" id="3V43oOQMAV0" role="2wV5jI">
      <node concept="l2Vlx" id="3V43oOQMAV1" role="2iSdaV" />
      <node concept="3F0ifn" id="3V43oOQMAV2" role="3EZMnx">
        <property role="3F0ifm" value="component types" />
        <node concept="Vb9p2" id="3V43oOQMAV3" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="3V43oOQMAV4" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3EZMnI" id="3V43oOQMAV5" role="3EZMnx">
        <node concept="l2Vlx" id="3V43oOQMAV6" role="2iSdaV" />
        <node concept="3F2HdR" id="3V43oOQMAV7" role="3EZMnx">
          <ref role="1NtTu8" to="rih5:3V43oOQJVDz" resolve="types" />
          <node concept="l2Vlx" id="3V43oOQMAV8" role="2czzBx" />
          <node concept="3F0ifn" id="3V43oOQMAV9" role="2czzBI">
            <property role="ilYzB" value="–" />
            <node concept="VPxyj" id="3V43oOQMAVa" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="pj6Ft" id="3V43oOQMAVb" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="pVoyu" id="3V43oOQMAVc" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3V43oOQMAVd" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="3V43oOQMAVe" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="3V43oOQMAVf" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="3V43oOQMAVi">
    <ref role="1XX52x" to="rih5:3V43oOQJVDu" resolve="ComponentType" />
    <node concept="3EZMnI" id="3V43oOQMAVj" role="2wV5jI">
      <node concept="l2Vlx" id="3V43oOQMAVk" role="2iSdaV" />
      <node concept="3F0A7n" id="3V43oOQMAVl" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="3V43oOQMAVm" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="3V43oOQMAVn" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
        <node concept="Vb9p2" id="3V43oOQMAVo" role="3F10Kt">
          <property role="Vbekb" value="g1_kEg4/ITALIC" />
        </node>
        <node concept="VechU" id="3V43oOQMAVp" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0ifn" id="3V43oOQMAV$" role="3EZMnx">
        <property role="3F0ifm" value="layer" />
        <node concept="VechU" id="3V43oOQMAV_" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="3V43oOQMAVC" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:3V43oOQJVDw" resolve="layer" />
      </node>
      <node concept="3F0ifn" id="3V43oOQMAVF" role="3EZMnx">
        <property role="3F0ifm" value="hosted" />
        <node concept="VechU" id="3V43oOQMAVG" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="3V43oOQMAVJ" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:3V43oOQJVDx" resolve="hosted" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="3V43oOQOtWt">
    <ref role="1XX52x" to="rih5:3V43oOQMAVN" resolve="RiskEvent" />
    <node concept="3EZMnI" id="3V43oOQOtWu" role="2wV5jI">
      <node concept="l2Vlx" id="3V43oOQOtWv" role="2iSdaV" />
      <node concept="3F0ifn" id="3V43oOQOtWw" role="3EZMnx">
        <property role="3F0ifm" value="risk event" />
        <node concept="Vb9p2" id="3V43oOQOtWx" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="3V43oOQOtWy" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="3V43oOQOtWz" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="PMmxH" id="3V43oOQOtW$" role="3EZMnx">
        <ref role="PMmxG" node="4k0ISXw$OXj" resolve="ComputedResult" />
      </node>
      <node concept="3F0ifn" id="7VgGtdjLMEZ" role="3EZMnx">
        <property role="3F0ifm" value="based on" />
        <node concept="pVoyu" id="7VgGtdjLMF0" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="7VgGtdjLMF1" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="7VgGtdjLMF2" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="7VgGtdjM3Jb" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:7VgGtdjLMEW" resolve="basedOn" />
        <node concept="1sVBvm" id="7VgGtdjM3Jc" role="1sWHZn">
          <node concept="3F0A7n" id="7VgGtdjM3Jd" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="3cLIQyvdgP9" role="3EZMnx">
        <property role="3F0ifm" value="acts on" />
        <node concept="pVoyu" id="3cLIQyvdgPa" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3cLIQyvdgPb" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3cLIQyvdgPc" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="3cLIQyvdxTl" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:3cLIQyvdgP0" resolve="actsOn" />
        <node concept="3F0ifn" id="3cLIQyvdxTm" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="3cLIQyvdxTn" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="l2Vlx" id="3cLIQyvdxTo" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="3V43oOQOtW_" role="3EZMnx">
        <property role="3F0ifm" value="likelihood" />
        <node concept="pVoyu" id="3V43oOQOtWA" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3V43oOQOtWB" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3V43oOQOtWC" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="3V43oOQOtWD" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:3V43oOQMAVS" resolve="likelihood" />
        <node concept="1sVBvm" id="3V43oOQOtWE" role="1sWHZn">
          <node concept="3F0A7n" id="3V43oOQOtWF" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="3V43oOQOtWG" role="3EZMnx">
        <property role="3F0ifm" value="consequences" />
        <node concept="pVoyu" id="3V43oOQOtWH" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3V43oOQOtWI" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3V43oOQOtWJ" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="3V43oOQOtWK" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="rih5:3V43oOQMAVQ" resolve="consequences" />
        <node concept="3F0ifn" id="3V43oOQOtWM" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="3V43oOQOtWN" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="l2Vlx" id="3V43oOQOtWO" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="3V43oOQOtWP" role="3EZMnx">
        <property role="3F0ifm" value="bundles" />
        <node concept="pVoyu" id="3V43oOQOtWQ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3V43oOQOtWR" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3V43oOQOtWS" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="3V43oOQOtWT" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:3V43oOQMAVR" resolve="bundles" />
        <node concept="3F0ifn" id="3V43oOQOtWV" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="3V43oOQOtWW" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="2iRkQZ" id="3V43oOQOtWX" role="2czzBx" />
        <node concept="pVoyu" id="3V43oOQOtWY" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3V43oOQOtWZ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="3V43oOQOtX0" role="3EZMnx">
        <node concept="pVoyu" id="3V43oOQOtX1" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="3V43oOQOtX4">
    <ref role="1XX52x" to="rih5:3V43oOQMAVM" resolve="RiskSelection" />
    <node concept="3EZMnI" id="3V43oOQOtX5" role="2wV5jI">
      <node concept="l2Vlx" id="3V43oOQOtX6" role="2iSdaV" />
      <node concept="3F0ifn" id="3V43oOQOtX7" role="3EZMnx">
        <property role="3F0ifm" value="risks of" />
        <node concept="VechU" id="3V43oOQOtX8" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="3V43oOQOtX9" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:3V43oOQMAVO" resolve="from" />
      </node>
      <node concept="3F0ifn" id="3V43oOQOtXa" role="3EZMnx">
        <property role="3F0ifm" value="at or above" />
        <node concept="VechU" id="3V43oOQOtXb" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="7PU2AjVZ_Vm" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:7PU2AjVZkPB" resolve="atLeast" />
        <node concept="1sVBvm" id="7PU2AjVZ_Vn" role="1sWHZn">
          <node concept="3F0A7n" id="7PU2AjVZ_Vo" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="3cLIQyvdxTU">
    <ref role="1XX52x" to="rih5:3cLIQyvdgOR" resolve="LikelihoodLimit" />
    <node concept="3EZMnI" id="3cLIQyvdxTV" role="2wV5jI">
      <node concept="l2Vlx" id="3cLIQyvdxTW" role="2iSdaV" />
      <node concept="1iCGBv" id="3cLIQyvdxTX" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:3cLIQyvdgOS" resolve="event" />
        <node concept="1sVBvm" id="3cLIQyvdxTY" role="1sWHZn">
          <node concept="3F0A7n" id="3cLIQyvdxTZ" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="VechU" id="3cLIQyvdxU0" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0ifn" id="3cLIQyvdxUc" role="3EZMnx">
        <property role="3F0ifm" value="→" />
        <node concept="VechU" id="3cLIQyvdxUd" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="3cLIQyvdxU1" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:3cLIQyvdgOT" resolve="likelihood" />
        <node concept="1sVBvm" id="3cLIQyvdxU2" role="1sWHZn">
          <node concept="3F0A7n" id="3cLIQyvdxU3" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="7PU2AjVZ_TU">
    <ref role="1XX52x" to="rih5:7PU2AjVZkP6" resolve="CommonRiskScale" />
    <node concept="3EZMnI" id="7PU2AjVZ_TV" role="2wV5jI">
      <node concept="l2Vlx" id="7PU2AjVZ_TW" role="2iSdaV" />
      <node concept="3F0ifn" id="7PU2AjVZ_TX" role="3EZMnx">
        <property role="3F0ifm" value="common risk scale" />
        <node concept="Vb9p2" id="7PU2AjVZ_TY" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="7PU2AjVZ_TZ" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0ifn" id="7PU2AjVZ_U0" role="3EZMnx">
        <property role="3F0ifm" value="lowest first" />
        <node concept="VechU" id="7PU2AjVZ_U1" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
        <node concept="pVoyu" id="7PU2AjVZ_U2" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="7PU2AjVZ_U3" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F2HdR" id="7PU2AjVZ_U4" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:7PU2AjVZkPc" resolve="levels" />
        <node concept="2iRkQZ" id="7PU2AjVZ_U6" role="2czzBx" />
        <node concept="pVoyu" id="7PU2AjVZ_U7" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="7PU2AjVZ_U8" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="7PU2AjVZ_Ub">
    <ref role="1XX52x" to="rih5:7PU2AjVZkP7" resolve="CommonRiskLevel" />
    <node concept="3EZMnI" id="7PU2AjVZ_Uc" role="2wV5jI">
      <node concept="l2Vlx" id="7PU2AjVZ_Ud" role="2iSdaV" />
      <node concept="3F0A7n" id="7PU2AjVZ_Ue" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="7PU2AjVZ_Uf" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="7PU2AjVZ_Ug" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="7PU2AjVZ_Uj">
    <ref role="1XX52x" to="rih5:7PU2AjVZkP8" resolve="RiskLevels" />
    <node concept="3EZMnI" id="7PU2AjVZ_Uk" role="2wV5jI">
      <node concept="l2Vlx" id="7PU2AjVZ_Ul" role="2iSdaV" />
      <node concept="3F0ifn" id="7PU2AjVZ_Um" role="3EZMnx">
        <property role="3F0ifm" value="risk levels" />
        <node concept="Vb9p2" id="7PU2AjVZ_Un" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="7PU2AjVZ_Uo" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0ifn" id="7PU2AjVZ_Up" role="3EZMnx">
        <property role="3F0ifm" value="lowest first, each on the common risk scale" />
        <node concept="VechU" id="7PU2AjVZ_Uq" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
        <node concept="pVoyu" id="7PU2AjVZ_Ur" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="7PU2AjVZ_Us" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F2HdR" id="7PU2AjVZ_Ut" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:7PU2AjVZkPf" resolve="levels" />
        <node concept="2iRkQZ" id="7PU2AjVZ_Uv" role="2czzBx" />
        <node concept="pVoyu" id="7PU2AjVZ_Uw" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="7PU2AjVZ_Ux" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="7PU2AjVZ_U$">
    <ref role="1XX52x" to="rih5:7PU2AjVZkP9" resolve="RiskLevel" />
    <node concept="3EZMnI" id="7PU2AjVZ_U_" role="2wV5jI">
      <node concept="l2Vlx" id="7PU2AjVZ_UA" role="2iSdaV" />
      <node concept="3F0A7n" id="7PU2AjVZ_UB" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="7PU2AjVZ_UC" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="7PU2AjVZ_UD" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
      </node>
      <node concept="3F0ifn" id="7PU2AjVZ_UE" role="3EZMnx">
        <property role="3F0ifm" value="common" />
        <node concept="VechU" id="7PU2AjVZ_UF" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="7PU2AjVZ_UG" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:7PU2AjVZkPh" resolve="common" />
        <node concept="1sVBvm" id="7PU2AjVZ_UH" role="1sWHZn">
          <node concept="3F0A7n" id="7PU2AjVZ_UI" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="7PU2AjVZ_UL">
    <ref role="1XX52x" to="rih5:7PU2AjVZkPa" resolve="RiskFormula" />
    <node concept="3EZMnI" id="7PU2AjVZ_UM" role="2wV5jI">
      <node concept="l2Vlx" id="7PU2AjVZ_UN" role="2iSdaV" />
      <node concept="3F0ifn" id="7PU2AjVZ_UO" role="3EZMnx">
        <property role="3F0ifm" value="risk formula" />
        <node concept="Vb9p2" id="7PU2AjVZ_UP" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="7PU2AjVZ_UQ" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0ifn" id="7PU2AjVZ_UR" role="3EZMnx">
        <property role="3F0ifm" value="score:" />
        <node concept="VechU" id="7PU2AjVZ_US" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
        <node concept="pVoyu" id="7PU2AjVZ_UT" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="7PU2AjVZ_UU" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0A7n" id="7PU2AjVZ_UV" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:7PU2AjVZkPj" resolve="combine" />
      </node>
      <node concept="3F0ifn" id="7PU2AjVZ_UW" role="3EZMnx">
        <property role="3F0ifm" value="of the impact level's value and the likelihood level's value" />
        <node concept="VechU" id="7PU2AjVZ_UX" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0ifn" id="7PU2AjVZ_UY" role="3EZMnx">
        <property role="3F0ifm" value="bands: from this score on → risk level" />
        <node concept="VechU" id="7PU2AjVZ_UZ" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
        <node concept="pVoyu" id="7PU2AjVZ_V0" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="7PU2AjVZ_V1" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F2HdR" id="7PU2AjVZ_V2" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:7PU2AjVZkPk" resolve="bands" />
        <node concept="2iRkQZ" id="7PU2AjVZ_V4" role="2czzBx" />
        <node concept="pVoyu" id="7PU2AjVZ_V5" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="7PU2AjVZ_V6" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="3dYHC9qtyqJ" role="3EZMnx">
        <property role="3F0ifm" value="resulting risk levels, computed from the formula (not edited here):" />
        <node concept="VechU" id="3dYHC9qtyqK" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
        <node concept="pVoyu" id="3dYHC9qtyqL" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3dYHC9qtyqM" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3gTLQM" id="7PU2AjVZBHU" role="3EZMnx">
        <node concept="pVoyu" id="7PU2AjVZBHV" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="7PU2AjVZBHW" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="3Fmcul" id="7PU2AjVZBHX" role="3FoqZy">
          <node concept="3clFbS" id="7PU2AjVZBHY" role="2VODD2">
            <node concept="3cpWs8" id="7PU2AjVZBHZ" role="3cqZAp">
              <node concept="3cpWsn" id="7PU2AjVZBI0" role="3cpWs9">
                <property role="TrG5h" value="actions" />
                <node concept="3uibUv" id="7PU2AjVZBI1" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
                <node concept="2OqwBi" id="7PU2AjVZBI2" role="33vP2m">
                  <node concept="2YIFZM" id="7PU2AjVZBI3" role="2Oq$k0">
                    <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                    <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
                  </node>
                  <node concept="liA8E" id="7PU2AjVZBI4" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                    <node concept="Xl_RD" id="7PU2AjVZBI5" role="37wK5m">
                      <property role="Xl_RC" value="arqn.editor.actions" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="7PU2AjVZBI6" role="3cqZAp">
              <node concept="2ZW3vV" id="7PU2AjVZBI7" role="3clFbw">
                <node concept="37vLTw" id="7PU2AjVZBI8" role="2ZW6bz">
                  <ref role="3cqZAo" node="7PU2AjVZBI0" resolve="actions" />
                </node>
                <node concept="3uibUv" id="7PU2AjVZBI9" role="2ZW6by">
                  <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                </node>
              </node>
              <node concept="3clFbS" id="7PU2AjVZBIa" role="3clFbx">
                <node concept="3cpWs8" id="7PU2AjVZBIb" role="3cqZAp">
                  <node concept="3cpWsn" id="7PU2AjVZBIc" role="3cpWs9">
                    <property role="TrG5h" value="view" />
                    <node concept="3uibUv" id="7PU2AjVZBId" role="1tU5fm">
                      <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                    </node>
                    <node concept="2OqwBi" id="7PU2AjVZBIe" role="33vP2m">
                      <node concept="1eOMI4" id="7PU2AjVZBIf" role="2Oq$k0">
                        <node concept="10QFUN" id="7PU2AjVZBIg" role="1eOMHV">
                          <node concept="37vLTw" id="7PU2AjVZBIh" role="10QFUP">
                            <ref role="3cqZAo" node="7PU2AjVZBI0" resolve="actions" />
                          </node>
                          <node concept="3uibUv" id="7PU2AjVZBIi" role="10QFUM">
                            <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                          </node>
                        </node>
                      </node>
                      <node concept="liA8E" id="7PU2AjVZBIj" role="2OqNvi">
                        <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                        <node concept="pncrf" id="7PU2AjVZBIk" role="37wK5m" />
                        <node concept="Xl_RD" id="7PU2AjVZBIl" role="37wK5m">
                          <property role="Xl_RC" value="riskMatrixView" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbJ" id="7PU2AjVZBIm" role="3cqZAp">
                  <node concept="2ZW3vV" id="7PU2AjVZBIn" role="3clFbw">
                    <node concept="37vLTw" id="7PU2AjVZBIo" role="2ZW6bz">
                      <ref role="3cqZAo" node="7PU2AjVZBIc" resolve="view" />
                    </node>
                    <node concept="3uibUv" id="7PU2AjVZBIp" role="2ZW6by">
                      <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                    </node>
                  </node>
                  <node concept="3clFbS" id="7PU2AjVZBIq" role="3clFbx">
                    <node concept="3cpWs6" id="7PU2AjVZBIr" role="3cqZAp">
                      <node concept="10QFUN" id="7PU2AjVZBIs" role="3cqZAk">
                        <node concept="37vLTw" id="7PU2AjVZBIt" role="10QFUP">
                          <ref role="3cqZAo" node="7PU2AjVZBIc" resolve="view" />
                        </node>
                        <node concept="3uibUv" id="7PU2AjVZBIu" role="10QFUM">
                          <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="7PU2AjVZBIv" role="3cqZAp">
              <node concept="2ShNRf" id="7PU2AjVZBIw" role="3cqZAk">
                <node concept="1pGfFk" id="7PU2AjVZBIx" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;()" resolve="JPanel" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="7PU2AjVZ_V9">
    <ref role="1XX52x" to="rih5:7PU2AjVZkPb" resolve="RiskBand" />
    <node concept="3EZMnI" id="7PU2AjVZ_Va" role="2wV5jI">
      <node concept="l2Vlx" id="7PU2AjVZ_Vb" role="2iSdaV" />
      <node concept="3F0ifn" id="7PU2AjVZ_Vc" role="3EZMnx">
        <property role="3F0ifm" value="from" />
        <node concept="VechU" id="7PU2AjVZ_Vd" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="7PU2AjVZ_Ve" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:7PU2AjVZkPm" resolve="minScore" />
      </node>
      <node concept="3F0ifn" id="7PU2AjVZ_Vf" role="3EZMnx">
        <property role="3F0ifm" value="→" />
        <node concept="VechU" id="7PU2AjVZ_Vg" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="7PU2AjVZ_Vh" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:7PU2AjVZkPn" resolve="level" />
        <node concept="1sVBvm" id="7PU2AjVZ_Vi" role="1sWHZn">
          <node concept="3F0A7n" id="7PU2AjVZ_Vj" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="yTHU0vUOyz">
    <property role="TrG5h" value="CommonTreatmentOption_Editor" />
    <ref role="1XX52x" to="rih5:yTHU0vUOyi" resolve="CommonTreatmentOption" />
    <node concept="3EZMnI" id="yTHU0vUOy$" role="2wV5jI">
      <node concept="l2Vlx" id="yTHU0vUOy_" role="2iSdaV" />
      <node concept="3F0A7n" id="yTHU0vUOyA" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="Vb9p2" id="yTHU0vUOyB" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="yTHU0vUOyC" role="3EZMnx">
        <property role="1O74Pk" value="true" />
        <property role="1$x2rV" value="" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="rih5:4P1t5ufdlmu" resolve="title" />
        <node concept="Vb9p2" id="yTHU0vUOyD" role="3F10Kt">
          <property role="Vbekb" value="g1_kEg4/ITALIC" />
        </node>
        <node concept="VechU" id="yTHU0vUOyE" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0ifn" id="yTHU0vUOyF" role="3EZMnx">
        <property role="3F0ifm" value="expects planned control" />
        <node concept="VechU" id="yTHU0vUOyG" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="yTHU0vUOyH" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:yTHU0vUOym" resolve="expectsPlannedControl" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="yTHU0vV5AQ">
    <property role="TrG5h" value="CommonTreatmentOptions_Editor" />
    <ref role="1XX52x" to="rih5:yTHU0vUOyh" resolve="CommonTreatmentOptions" />
    <node concept="3EZMnI" id="yTHU0vV5AR" role="2wV5jI">
      <node concept="l2Vlx" id="yTHU0vV5AS" role="2iSdaV" />
      <node concept="3F0ifn" id="yTHU0vV5AT" role="3EZMnx">
        <property role="3F0ifm" value="common treatment options" />
        <node concept="Vb9p2" id="yTHU0vV5AU" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="yTHU0vV5AV" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0ifn" id="yTHU0vV5AW" role="3EZMnx">
        <property role="3F0ifm" value="the general ways to treat a risk; a methodology's own options name the one they stand for" />
        <node concept="VechU" id="yTHU0vV5AX" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
        <node concept="pVoyu" id="yTHU0vV5AY" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="yTHU0vV5AZ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F2HdR" id="yTHU0vV5B0" role="3EZMnx">
        <ref role="1NtTu8" to="rih5:yTHU0vUOyk" resolve="options" />
        <node concept="2iRkQZ" id="yTHU0vV5B1" role="2czzBx" />
        <node concept="pVoyu" id="yTHU0vV5B2" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="yTHU0vV5B3" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
</model>

