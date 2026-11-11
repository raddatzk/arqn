<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:2dcdf2bc-913f-472d-af21-51db27f57737(arqn.core.behavior)">
  <persistence version="9" />
  <languages>
    <use id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel" version="19" />
    <use id="af65afd8-f0dd-4942-87d9-63a55f2a9db1" name="jetbrains.mps.lang.behavior" version="2" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <devkit ref="fbc25dd2-5da4-483a-8b19-70928e1b62d7(jetbrains.mps.devkit.general-purpose)" />
  </languages>
  <imports>
    <import index="mhbf" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.model(MPS.OpenAPI/)" />
    <import index="rih5" ref="r:51fbdd66-3e6e-4b27-b9df-8cf503f095fd(arqn.core.structure)" />
    <import index="tpcu" ref="r:00000000-0000-4000-0000-011c89590282(jetbrains.mps.lang.core.behavior)" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" />
  </imports>
  <registry>
    <language id="af65afd8-f0dd-4942-87d9-63a55f2a9db1" name="jetbrains.mps.lang.behavior">
      <concept id="1225194240794" name="jetbrains.mps.lang.behavior.structure.ConceptBehavior" flags="ng" index="13h7C7">
        <reference id="1225194240799" name="concept" index="13h7C2" />
        <child id="1225194240805" name="method" index="13h7CS" />
        <child id="1225194240801" name="constructor" index="13h7CW" />
      </concept>
      <concept id="1225194413805" name="jetbrains.mps.lang.behavior.structure.ConceptConstructorDeclaration" flags="in" index="13hLZK" />
      <concept id="1225194472830" name="jetbrains.mps.lang.behavior.structure.ConceptMethodDeclaration" flags="ng" index="13i0hz">
        <property id="1225194472832" name="isVirtual" index="13i0it" />
        <reference id="1225194472831" name="overriddenMethod" index="13i0hy" />
      </concept>
      <concept id="1225194691553" name="jetbrains.mps.lang.behavior.structure.ThisNodeExpression" flags="nn" index="13iPFW" />
    </language>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1080223426719" name="jetbrains.mps.baseLanguage.structure.OrExpression" flags="nn" index="22lmx$" />
      <concept id="1215693861676" name="jetbrains.mps.baseLanguage.structure.BaseAssignmentExpression" flags="nn" index="d038R">
        <child id="1068498886297" name="rValue" index="37vLTx" />
        <child id="1068498886295" name="lValue" index="37vLTJ" />
      </concept>
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="1239714755177" name="jetbrains.mps.baseLanguage.structure.AbstractUnaryNumberOperation" flags="nn" index="2$Kvd9">
        <child id="1239714902950" name="expression" index="2$L3a6" />
      </concept>
      <concept id="1154032098014" name="jetbrains.mps.baseLanguage.structure.AbstractLoopStatement" flags="nn" index="2LF5Ji">
        <child id="1154032183016" name="body" index="2LFqv$" />
      </concept>
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1137021947720" name="jetbrains.mps.baseLanguage.structure.ConceptFunction" flags="in" index="2VMwT0">
        <child id="1137022507850" name="body" index="2VODD2" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1070534058343" name="jetbrains.mps.baseLanguage.structure.NullLiteral" flags="nn" index="10Nm6u" />
      <concept id="1070534370425" name="jetbrains.mps.baseLanguage.structure.IntegerType" flags="in" index="10Oyi0" />
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="1068498886294" name="jetbrains.mps.baseLanguage.structure.AssignmentExpression" flags="nn" index="37vLTI" />
      <concept id="1225271177708" name="jetbrains.mps.baseLanguage.structure.StringType" flags="in" index="17QB3L" />
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="1068580123132" name="jetbrains.mps.baseLanguage.structure.BaseMethodDeclaration" flags="ng" index="3clF44">
        <child id="1068580123133" name="returnType" index="3clF45" />
        <child id="1068580123135" name="body" index="3clF47" />
      </concept>
      <concept id="1068580123152" name="jetbrains.mps.baseLanguage.structure.EqualsExpression" flags="nn" index="3clFbC" />
      <concept id="1068580123155" name="jetbrains.mps.baseLanguage.structure.ExpressionStatement" flags="nn" index="3clFbF">
        <child id="1068580123156" name="expression" index="3clFbG" />
      </concept>
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068580320020" name="jetbrains.mps.baseLanguage.structure.IntegerConstant" flags="nn" index="3cmrfG">
        <property id="1068580320021" name="value" index="3cmrfH" />
      </concept>
      <concept id="1068581242875" name="jetbrains.mps.baseLanguage.structure.PlusExpression" flags="nn" index="3cpWs3" />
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
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1107535904670" name="jetbrains.mps.baseLanguage.structure.ClassifierType" flags="in" index="3uibUv">
        <reference id="1107535924139" name="classifier" index="3uigEE" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
      <concept id="1214918800624" name="jetbrains.mps.baseLanguage.structure.PostfixIncrementExpression" flags="nn" index="3uNrnE" />
      <concept id="1073239437375" name="jetbrains.mps.baseLanguage.structure.NotEqualsExpression" flags="nn" index="3y3z36" />
      <concept id="1178549954367" name="jetbrains.mps.baseLanguage.structure.IVisible" flags="ngI" index="1B3ioH">
        <child id="1178549979242" name="visibility" index="1B3o_S" />
      </concept>
      <concept id="1144226303539" name="jetbrains.mps.baseLanguage.structure.ForeachStatement" flags="nn" index="1DcWWT">
        <child id="1144226360166" name="iterable" index="1DdaDG" />
      </concept>
      <concept id="1144230876926" name="jetbrains.mps.baseLanguage.structure.AbstractForStatement" flags="nn" index="1DupvO">
        <child id="1144230900587" name="variable" index="1Duv9x" />
      </concept>
      <concept id="1163668896201" name="jetbrains.mps.baseLanguage.structure.TernaryOperatorExpression" flags="nn" index="3K4zz7">
        <child id="1163668914799" name="condition" index="3K4Cdx" />
        <child id="1163668922816" name="ifTrue" index="3K4E3e" />
        <child id="1163668934364" name="ifFalse" index="3K4GZi" />
      </concept>
      <concept id="1146644602865" name="jetbrains.mps.baseLanguage.structure.PublicVisibility" flags="nn" index="3Tm1VV" />
      <concept id="1080120340718" name="jetbrains.mps.baseLanguage.structure.AndExpression" flags="nn" index="1Wc70l" />
    </language>
    <language id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel">
      <concept id="1138056022639" name="jetbrains.mps.lang.smodel.structure.SPropertyAccess" flags="nn" index="3TrcHB">
        <reference id="1138056395725" name="property" index="3TsBF5" />
      </concept>
      <concept id="1138056282393" name="jetbrains.mps.lang.smodel.structure.SLinkListAccess" flags="nn" index="3Tsc0h">
        <reference id="1138056546658" name="link" index="3TtcxE" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="13h7C7" id="f9QWLPwnm5">
    <ref role="13h7C2" to="rih5:f9QWLPw3Ry" resolve="ElementFile" />
    <node concept="13hLZK" id="f9QWLPwnm6" role="13h7CW">
      <node concept="3clFbS" id="f9QWLPwnm7" role="2VODD2" />
    </node>
    <node concept="13i0hz" id="f9QWLPwnm8" role="13h7CS">
      <property role="TrG5h" value="getPresentation" />
      <property role="13i0it" value="true" />
      <ref role="13i0hy" to="tpcu:hEwIMiw" resolve="getPresentation" />
      <node concept="3Tm1VV" id="f9QWLPwnmc" role="1B3o_S" />
      <node concept="17QB3L" id="f9QWLPwnmd" role="3clF45" />
      <node concept="3clFbS" id="4k0ISXwzelg" role="3clF47">
        <node concept="3cpWs8" id="4k0ISXwzek9" role="3cqZAp">
          <node concept="3cpWsn" id="4k0ISXwzek8" role="3cpWs9">
            <property role="TrG5h" value="first" />
            <node concept="3uibUv" id="4k0ISXwzeka" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="10Nm6u" id="4k0ISXwzekb" role="33vP2m" />
          </node>
        </node>
        <node concept="3cpWs8" id="4k0ISXwzekd" role="3cqZAp">
          <node concept="3cpWsn" id="4k0ISXwzekc" role="3cpWs9">
            <property role="TrG5h" value="count" />
            <node concept="10Oyi0" id="4k0ISXwzeke" role="1tU5fm" />
            <node concept="3cmrfG" id="4k0ISXwzekf" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="4k0ISXwzekg" role="3cqZAp">
          <node concept="2OqwBi" id="4k0ISXwzekz" role="1DdaDG">
            <node concept="13iPFW" id="4k0ISXwzfoZ" role="2Oq$k0" />
            <node concept="3Tsc0h" id="4k0ISXwzfp2" role="2OqNvi">
              <ref role="3TtcxE" to="rih5:f9QWLPw3R$" resolve="elements" />
            </node>
          </node>
          <node concept="3cpWsn" id="4k0ISXwzekw" role="1Duv9x">
            <property role="TrG5h" value="element" />
            <node concept="3uibUv" id="4k0ISXwzeky" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
          </node>
          <node concept="3clFbS" id="4k0ISXwzeki" role="2LFqv$">
            <node concept="3clFbF" id="4k0ISXwzekj" role="3cqZAp">
              <node concept="3uNrnE" id="4k0ISXwzekk" role="3clFbG">
                <node concept="37vLTw" id="4k0ISXwzekl" role="2$L3a6">
                  <ref role="3cqZAo" node="4k0ISXwzekc" resolve="count" />
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="4k0ISXwzekm" role="3cqZAp">
              <node concept="3clFbC" id="4k0ISXwzekn" role="3clFbw">
                <node concept="37vLTw" id="4k0ISXwzeko" role="3uHU7B">
                  <ref role="3cqZAo" node="4k0ISXwzek8" resolve="first" />
                </node>
                <node concept="10Nm6u" id="4k0ISXwzekp" role="3uHU7w" />
              </node>
              <node concept="3clFbS" id="4k0ISXwzekr" role="3clFbx">
                <node concept="3clFbF" id="4k0ISXwzeks" role="3cqZAp">
                  <node concept="37vLTI" id="4k0ISXwzekt" role="3clFbG">
                    <node concept="37vLTw" id="4k0ISXwzeku" role="37vLTJ">
                      <ref role="3cqZAo" node="4k0ISXwzek8" resolve="first" />
                    </node>
                    <node concept="2OqwBi" id="4k0ISXwzelw" role="37vLTx">
                      <node concept="37vLTw" id="4k0ISXwzelj" role="2Oq$k0">
                        <ref role="3cqZAo" node="4k0ISXwzekw" resolve="element" />
                      </node>
                      <node concept="liA8E" id="4k0ISXwzelx" role="2OqNvi">
                        <ref role="37wK5l" to="mhbf:~SNode.getName()" resolve="getName" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4k0ISXwzekA" role="3cqZAp">
          <node concept="1Wc70l" id="4k0ISXwzekB" role="3clFbw">
            <node concept="3clFbC" id="4k0ISXwzekC" role="3uHU7B">
              <node concept="37vLTw" id="4k0ISXwzekD" role="3uHU7B">
                <ref role="3cqZAo" node="4k0ISXwzekc" resolve="count" />
              </node>
              <node concept="3cmrfG" id="4k0ISXwzekE" role="3uHU7w">
                <property role="3cmrfH" value="1" />
              </node>
            </node>
            <node concept="3y3z36" id="4k0ISXwzekF" role="3uHU7w">
              <node concept="37vLTw" id="4k0ISXwzekG" role="3uHU7B">
                <ref role="3cqZAo" node="4k0ISXwzek8" resolve="first" />
              </node>
              <node concept="10Nm6u" id="4k0ISXwzekH" role="3uHU7w" />
            </node>
          </node>
          <node concept="3clFbS" id="4k0ISXwzekJ" role="3clFbx">
            <node concept="3cpWs6" id="4k0ISXwzekK" role="3cqZAp">
              <node concept="37vLTw" id="4k0ISXwzekL" role="3cqZAk">
                <ref role="3cqZAo" node="4k0ISXwzek8" resolve="first" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4k0ISXwzekN" role="3cqZAp">
          <node concept="3cpWsn" id="4k0ISXwzekM" role="3cpWs9">
            <property role="TrG5h" value="file" />
            <node concept="3uibUv" id="4k0ISXwzekO" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="2OqwBi" id="4k0ISXwzekP" role="33vP2m">
              <node concept="13iPFW" id="4k0ISXwzfpd" role="2Oq$k0" />
              <node concept="3TrcHB" id="4k0ISXwzfpg" role="2OqNvi">
                <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4k0ISXwzekS" role="3cqZAp">
          <node concept="22lmx$" id="4k0ISXwzekT" role="3clFbw">
            <node concept="3clFbC" id="4k0ISXwzekU" role="3uHU7B">
              <node concept="37vLTw" id="4k0ISXwzekV" role="3uHU7B">
                <ref role="3cqZAo" node="4k0ISXwzekM" resolve="file" />
              </node>
              <node concept="10Nm6u" id="4k0ISXwzekW" role="3uHU7w" />
            </node>
            <node concept="3clFbC" id="4k0ISXwzekX" role="3uHU7w">
              <node concept="2OqwBi" id="4k0ISXwzelK" role="3uHU7B">
                <node concept="37vLTw" id="4k0ISXwzell" role="2Oq$k0">
                  <ref role="3cqZAo" node="4k0ISXwzekM" resolve="file" />
                </node>
                <node concept="liA8E" id="4k0ISXwzelL" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.length()" resolve="length" />
                </node>
              </node>
              <node concept="3cmrfG" id="4k0ISXwzekZ" role="3uHU7w">
                <property role="3cmrfH" value="0" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4k0ISXwzel1" role="3clFbx">
            <node concept="3clFbF" id="4k0ISXwzel2" role="3cqZAp">
              <node concept="37vLTI" id="4k0ISXwzel3" role="3clFbG">
                <node concept="37vLTw" id="4k0ISXwzel4" role="37vLTJ">
                  <ref role="3cqZAo" node="4k0ISXwzekM" resolve="file" />
                </node>
                <node concept="37vLTw" id="4k0ISXwzel5" role="37vLTx">
                  <ref role="3cqZAo" node="4k0ISXwzek8" resolve="first" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4k0ISXwzel6" role="3cqZAp">
          <node concept="1eOMI4" id="4k0ISXwzelf" role="3cqZAk">
            <node concept="3K4zz7" id="4k0ISXwzele" role="1eOMHV">
              <node concept="3y3z36" id="4k0ISXwzel7" role="3K4Cdx">
                <node concept="37vLTw" id="4k0ISXwzel8" role="3uHU7B">
                  <ref role="3cqZAo" node="4k0ISXwzekM" resolve="file" />
                </node>
                <node concept="10Nm6u" id="4k0ISXwzel9" role="3uHU7w" />
              </node>
              <node concept="1eOMI4" id="6wwxzcw_7t2" role="3K4E3e">
                <node concept="3K4zz7" id="6wwxzcw_7t1" role="1eOMHV">
                  <node concept="3clFbC" id="6wwxzcw_7sS" role="3K4Cdx">
                    <node concept="37vLTw" id="6wwxzcw_7sT" role="3uHU7B">
                      <ref role="3cqZAo" node="4k0ISXwzekc" resolve="count" />
                    </node>
                    <node concept="3cmrfG" id="6wwxzcw_7sU" role="3uHU7w">
                      <property role="3cmrfH" value="1" />
                    </node>
                  </node>
                  <node concept="2OqwBi" id="6wwxzcw_7tl" role="3K4E3e">
                    <node concept="37vLTw" id="6wwxzcw_7t3" role="2Oq$k0">
                      <ref role="3cqZAo" node="4k0ISXwzekM" resolve="file" />
                    </node>
                    <node concept="liA8E" id="6wwxzcw_7tm" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.replace(java.lang.CharSequence,java.lang.CharSequence)" resolve="replace" />
                      <node concept="Xl_RD" id="6wwxzcw_7tn" role="37wK5m">
                        <property role="Xl_RC" value="-" />
                      </node>
                      <node concept="Xl_RD" id="6wwxzcw_7to" role="37wK5m">
                        <property role="Xl_RC" value=" " />
                      </node>
                    </node>
                  </node>
                  <node concept="3cpWs3" id="6wwxzcw_7sY" role="3K4GZi">
                    <node concept="37vLTw" id="6wwxzcw_7sZ" role="3uHU7B">
                      <ref role="3cqZAo" node="4k0ISXwzekM" resolve="file" />
                    </node>
                    <node concept="Xl_RD" id="6wwxzcw_7t0" role="3uHU7w">
                      <property role="Xl_RC" value=".yaml" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="Xl_RD" id="4k0ISXwzeld" role="3K4GZi">
                <property role="Xl_RC" value="(new file)" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

