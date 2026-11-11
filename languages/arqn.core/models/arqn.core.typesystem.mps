<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:f0d4afc4-60c5-422c-a4e4-8e022b14a0a7(arqn.core.typesystem)">
  <persistence version="9" />
  <languages>
    <use id="7a5dda62-9140-4668-ab76-d5ed1746f2b2" name="jetbrains.mps.lang.typesystem" version="5" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <devkit ref="00000000-0000-4000-0000-1de82b3a4936(jetbrains.mps.devkit.aspect.typesystem)" />
  </languages>
  <imports>
    <import index="mhbf" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.model(MPS.OpenAPI/)" />
    <import index="lui2" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.module(MPS.OpenAPI/)" />
    <import index="w1kc" ref="86441d7a-e194-42da-81a5-2161ec62a379/java:jetbrains.mps.smodel(MPS.Workbench/)" />
    <import index="33ny" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util(JDK/)" />
    <import index="w1kd" ref="6ed54515-acc8-4d1e-a16c-9fd6cfe951ea/java:jetbrains.mps.smodel(MPS.Core/)" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
    <import index="rih5" ref="r:51fbdd66-3e6e-4b27-b9df-8cf503f095fd(arqn.core.structure)" />
    <import index="c17a" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.language(MPS.OpenAPI/)" />
    <import index="82uw" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util.function(JDK/)" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1080223426719" name="jetbrains.mps.baseLanguage.structure.OrExpression" flags="nn" index="22lmx$" />
      <concept id="1082485599095" name="jetbrains.mps.baseLanguage.structure.BlockStatement" flags="nn" index="9aQIb">
        <child id="1082485599096" name="statements" index="9aQI4" />
      </concept>
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="1154032098014" name="jetbrains.mps.baseLanguage.structure.AbstractLoopStatement" flags="nn" index="2LF5Ji">
        <child id="1154032183016" name="body" index="2LFqv$" />
      </concept>
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1145552977093" name="jetbrains.mps.baseLanguage.structure.GenericNewExpression" flags="nn" index="2ShNRf">
        <child id="1145553007750" name="creator" index="2ShVmc" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1081236700938" name="jetbrains.mps.baseLanguage.structure.StaticMethodDeclaration" flags="ig" index="2YIFZL" />
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1081256982272" name="jetbrains.mps.baseLanguage.structure.InstanceOfExpression" flags="nn" index="2ZW3vV">
        <child id="1081256993305" name="classType" index="2ZW6by" />
        <child id="1081256993304" name="leftExpression" index="2ZW6bz" />
      </concept>
      <concept id="1070534058343" name="jetbrains.mps.baseLanguage.structure.NullLiteral" flags="nn" index="10Nm6u" />
      <concept id="1070534644030" name="jetbrains.mps.baseLanguage.structure.BooleanType" flags="in" index="10P_77" />
      <concept id="1070534934090" name="jetbrains.mps.baseLanguage.structure.CastExpression" flags="nn" index="10QFUN">
        <child id="1070534934091" name="type" index="10QFUM" />
        <child id="1070534934092" name="expression" index="10QFUP" />
      </concept>
      <concept id="1068390468198" name="jetbrains.mps.baseLanguage.structure.ClassConcept" flags="ig" index="312cEu" />
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1513279640923991009" name="jetbrains.mps.baseLanguage.structure.IGenericClassCreator" flags="ngI" index="366HgL">
        <property id="1513279640906337053" name="inferTypeParams" index="373rjd" />
      </concept>
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="1068498886292" name="jetbrains.mps.baseLanguage.structure.ParameterDeclaration" flags="ir" index="37vLTG" />
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="1068580123132" name="jetbrains.mps.baseLanguage.structure.BaseMethodDeclaration" flags="ng" index="3clF44">
        <child id="1068580123133" name="returnType" index="3clF45" />
        <child id="1068580123134" name="parameter" index="3clF46" />
        <child id="1068580123135" name="body" index="3clF47" />
      </concept>
      <concept id="1068580123152" name="jetbrains.mps.baseLanguage.structure.EqualsExpression" flags="nn" index="3clFbC" />
      <concept id="1068580123155" name="jetbrains.mps.baseLanguage.structure.ExpressionStatement" flags="nn" index="3clFbF">
        <child id="1068580123156" name="expression" index="3clFbG" />
      </concept>
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1082485599094" name="ifFalseStatement" index="9aQIa" />
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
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
      <concept id="1081516740877" name="jetbrains.mps.baseLanguage.structure.NotExpression" flags="nn" index="3fqX7Q">
        <child id="1081516765348" name="expression" index="3fr31v" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1212685548494" name="jetbrains.mps.baseLanguage.structure.ClassCreator" flags="nn" index="1pGfFk">
        <child id="1212687122400" name="typeParameter" index="1pMfVU" />
      </concept>
      <concept id="1107461130800" name="jetbrains.mps.baseLanguage.structure.Classifier" flags="ng" index="3pOWGL">
        <property id="2791683072064593257" name="packageName" index="2HnT6v" />
        <child id="5375687026011219971" name="member" index="jymVt" unordered="true" />
      </concept>
      <concept id="7812454656619025412" name="jetbrains.mps.baseLanguage.structure.LocalMethodCall" flags="nn" index="1rXfSq" />
      <concept id="1107535904670" name="jetbrains.mps.baseLanguage.structure.ClassifierType" flags="in" index="3uibUv">
        <reference id="1107535924139" name="classifier" index="3uigEE" />
        <child id="1109201940907" name="parameter" index="11_B2D" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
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
      <concept id="1146644623116" name="jetbrains.mps.baseLanguage.structure.PrivateVisibility" flags="nn" index="3Tm6S6" />
      <concept id="1080120340718" name="jetbrains.mps.baseLanguage.structure.AndExpression" flags="nn" index="1Wc70l" />
    </language>
    <language id="f2801650-65d5-424e-bb1b-463a8781b786" name="jetbrains.mps.baseLanguage.javadoc">
      <concept id="5349172909345532724" name="jetbrains.mps.baseLanguage.javadoc.structure.MethodDocComment" flags="ng" index="P$JXv" />
      <concept id="2068944020170241612" name="jetbrains.mps.baseLanguage.javadoc.structure.ClassifierDocComment" flags="ng" index="3UR2Jj" />
      <concept id="5085607816302529296" name="jetbrains.mps.baseLanguage.javadoc.structure.IHoldCommentLines" flags="ngI" index="1VezTd">
        <child id="5085607816302529587" name="commentBody" index="1Vez_I" />
      </concept>
    </language>
    <language id="7a5dda62-9140-4668-ab76-d5ed1746f2b2" name="jetbrains.mps.lang.typesystem">
      <concept id="1207055528241" name="jetbrains.mps.lang.typesystem.structure.WarningStatement" flags="nn" index="a7r0C">
        <child id="1207055552304" name="warningText" index="a7wSD" />
      </concept>
      <concept id="1175517767210" name="jetbrains.mps.lang.typesystem.structure.ReportErrorStatement" flags="nn" index="2MkqsV">
        <child id="1175517851849" name="errorString" index="2MkJ7o" />
      </concept>
      <concept id="1195213580585" name="jetbrains.mps.lang.typesystem.structure.AbstractCheckingRule" flags="ig" index="18hYwZ">
        <child id="1195213635060" name="body" index="18ibNy" />
      </concept>
      <concept id="1195214364922" name="jetbrains.mps.lang.typesystem.structure.NonTypesystemRule" flags="ig" index="18kY7G" />
      <concept id="3937244445246642777" name="jetbrains.mps.lang.typesystem.structure.AbstractReportStatement" flags="ng" index="1urrMJ">
        <child id="3937244445246642781" name="nodeToReport" index="1urrMF" />
      </concept>
      <concept id="1174642788531" name="jetbrains.mps.lang.typesystem.structure.ConceptReference" flags="ig" index="1YaCAy">
        <reference id="1174642800329" name="concept" index="1YaFvo" />
      </concept>
      <concept id="1174648085619" name="jetbrains.mps.lang.typesystem.structure.AbstractRule" flags="ng" index="1YuPPy">
        <child id="1174648101952" name="applicableNode" index="1YuTPh" />
      </concept>
      <concept id="1174650418652" name="jetbrains.mps.lang.typesystem.structure.ApplicableNodeReference" flags="nn" index="1YBJjd">
        <reference id="1174650432090" name="applicableNode" index="1YBMHb" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <child id="5169995583184591170" name="smodelAttribute" index="lGtFl" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
    <language id="c7fb639f-be78-4307-89b0-b5959c3fa8c8" name="jetbrains.mps.lang.text">
      <concept id="155656958578482948" name="jetbrains.mps.lang.text.structure.Word" flags="nn" index="3oM_SD">
        <property id="155656958578482949" name="value" index="3oM_SC" />
      </concept>
      <concept id="2535923850359271782" name="jetbrains.mps.lang.text.structure.Line" flags="nn" index="1PaTwC">
        <child id="2535923850359271783" name="elements" index="1PaTwD" />
      </concept>
    </language>
  </registry>
  <node concept="18kY7G" id="iStxYtYg9x">
    <property role="TrG5h" value="check_UniqueElementName" />
    <node concept="1YaCAy" id="iStxYtYg9y" role="1YuTPh">
      <property role="TrG5h" value="element" />
      <ref role="1YaFvo" to="rih5:4P1t5ufdlks" resolve="IArqnElement" />
    </node>
    <node concept="3clFbS" id="iStxYtYg9z" role="18ibNy">
      <node concept="3cpWs8" id="iStxYtYg9C" role="3cqZAp">
        <node concept="3cpWsn" id="iStxYtYg9B" role="3cpWs9">
          <property role="TrG5h" value="message" />
          <node concept="3uibUv" id="iStxYtYg9D" role="1tU5fm">
            <ref role="3uigEE" to="wyt6:~String" resolve="String" />
          </node>
          <node concept="2YIFZM" id="iStxYtYg9N" role="33vP2m">
            <ref role="1Pybhc" node="f9QWLPwAZf" resolve="ElementNames" />
            <ref role="37wK5l" node="f9QWLPwAZh" resolve="duplicateMessage" />
            <node concept="1YBJjd" id="iStxYtYgaY" role="37wK5m">
              <ref role="1YBMHb" node="iStxYtYg9y" resolve="element" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="iStxYtYg9G" role="3cqZAp">
        <node concept="3y3z36" id="iStxYtYg9H" role="3clFbw">
          <node concept="37vLTw" id="iStxYtYg9I" role="3uHU7B">
            <ref role="3cqZAo" node="iStxYtYg9B" resolve="message" />
          </node>
          <node concept="10Nm6u" id="iStxYtYg9J" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="iStxYtYgb1" role="3clFbx">
          <node concept="2MkqsV" id="iStxYtYgb2" role="3cqZAp">
            <node concept="37vLTw" id="iStxYtYgb3" role="2MkJ7o">
              <ref role="3cqZAo" node="iStxYtYg9B" resolve="message" />
            </node>
            <node concept="1YBJjd" id="iStxYtYgb4" role="1urrMF">
              <ref role="1YBMHb" node="iStxYtYg9y" resolve="element" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="312cEu" id="f9QWLPwAZf">
    <property role="TrG5h" value="ElementNames" />
    <property role="2HnT6v" value="arqn.core.typesystem" />
    <node concept="3Tm1VV" id="f9QWLPwAZg" role="1B3o_S" />
    <node concept="3UR2Jj" id="f9QWLPwB2y" role="lGtFl">
      <node concept="1PaTwC" id="f9QWLPwB2z" role="1Vez_I">
        <node concept="3oM_SD" id="f9QWLPwB2$" role="1PaTwD">
          <property role="3oM_SC" value="" />
        </node>
      </node>
      <node concept="1PaTwC" id="f9QWLPwB2G" role="1Vez_I">
        <node concept="3oM_SD" id="f9QWLPwB2H" role="1PaTwD">
          <property role="3oM_SC" value="Element" />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2I" role="1PaTwD">
          <property role="3oM_SC" value="names" />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2J" role="1PaTwD">
          <property role="3oM_SC" value="identify" />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2K" role="1PaTwD">
          <property role="3oM_SC" value="elements" />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2L" role="1PaTwD">
          <property role="3oM_SC" value="across" />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2M" role="1PaTwD">
          <property role="3oM_SC" value="a" />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2N" role="1PaTwD">
          <property role="3oM_SC" value="model" />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2O" role="1PaTwD">
          <property role="3oM_SC" value="and" />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2P" role="1PaTwD">
          <property role="3oM_SC" value="its" />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2Q" role="1PaTwD">
          <property role="3oM_SC" value="imports" />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2R" role="1PaTwD">
          <property role="3oM_SC" value="(persistence" />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2S" role="1PaTwD">
          <property role="3oM_SC" value="format," />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2T" role="1PaTwD">
          <property role="3oM_SC" value="section" />
        </node>
        <node concept="3oM_SD" id="f9QWLPwB2U" role="1PaTwD">
          <property role="3oM_SC" value="6)." />
        </node>
      </node>
    </node>
    <node concept="2YIFZL" id="f9QWLPwAZh" role="jymVt">
      <property role="TrG5h" value="duplicateMessage" />
      <node concept="37vLTG" id="f9QWLPwAZi" role="3clF46">
        <property role="TrG5h" value="element" />
        <node concept="3uibUv" id="f9QWLPwAZj" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="f9QWLPwAZk" role="3clF47">
        <node concept="3clFbJ" id="f9QWLPwAZl" role="3cqZAp">
          <node concept="3fqX7Q" id="f9QWLPwAZm" role="3clFbw">
            <node concept="1rXfSq" id="f9QWLPwAZn" role="3fr31v">
              <ref role="37wK5l" node="f9QWLPwB1h" resolve="isElement" />
              <node concept="37vLTw" id="f9QWLPwAZo" role="37wK5m">
                <ref role="3cqZAo" node="f9QWLPwAZi" resolve="element" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="f9QWLPwAZq" role="3clFbx">
            <node concept="3cpWs6" id="f9QWLPwAZr" role="3cqZAp">
              <node concept="10Nm6u" id="f9QWLPwAZs" role="3cqZAk" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="f9QWLPwAZu" role="3cqZAp">
          <node concept="3cpWsn" id="f9QWLPwAZt" role="3cpWs9">
            <property role="TrG5h" value="name" />
            <node concept="3uibUv" id="f9QWLPwAZv" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="2OqwBi" id="f9QWLPwBsA" role="33vP2m">
              <node concept="37vLTw" id="f9QWLPwBqG" role="2Oq$k0">
                <ref role="3cqZAo" node="f9QWLPwAZi" resolve="element" />
              </node>
              <node concept="liA8E" id="f9QWLPwBsB" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getName()" resolve="getName" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="f9QWLPwAZx" role="3cqZAp">
          <node concept="22lmx$" id="f9QWLPwAZy" role="3clFbw">
            <node concept="3clFbC" id="f9QWLPwAZz" role="3uHU7B">
              <node concept="37vLTw" id="f9QWLPwAZ$" role="3uHU7B">
                <ref role="3cqZAo" node="f9QWLPwAZt" resolve="name" />
              </node>
              <node concept="10Nm6u" id="f9QWLPwAZ_" role="3uHU7w" />
            </node>
            <node concept="2OqwBi" id="f9QWLPwBsQ" role="3uHU7w">
              <node concept="37vLTw" id="f9QWLPwBqK" role="2Oq$k0">
                <ref role="3cqZAo" node="f9QWLPwAZt" resolve="name" />
              </node>
              <node concept="liA8E" id="f9QWLPwBsR" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.isEmpty()" resolve="isEmpty" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="f9QWLPwAZC" role="3clFbx">
            <node concept="3cpWs6" id="f9QWLPwAZD" role="3cqZAp">
              <node concept="10Nm6u" id="f9QWLPwAZE" role="3cqZAk" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="f9QWLPwAZG" role="3cqZAp">
          <node concept="3cpWsn" id="f9QWLPwAZF" role="3cpWs9">
            <property role="TrG5h" value="model" />
            <node concept="3uibUv" id="f9QWLPwAZH" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SModel" resolve="SModel" />
            </node>
            <node concept="2OqwBi" id="f9QWLPwBt1" role="33vP2m">
              <node concept="37vLTw" id="f9QWLPwBqO" role="2Oq$k0">
                <ref role="3cqZAo" node="f9QWLPwAZi" resolve="element" />
              </node>
              <node concept="liA8E" id="f9QWLPwBt2" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getModel()" resolve="getModel" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="f9QWLPwAZJ" role="3cqZAp">
          <node concept="3clFbC" id="f9QWLPwAZK" role="3clFbw">
            <node concept="37vLTw" id="f9QWLPwAZL" role="3uHU7B">
              <ref role="3cqZAo" node="f9QWLPwAZF" resolve="model" />
            </node>
            <node concept="10Nm6u" id="f9QWLPwAZM" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="f9QWLPwAZO" role="3clFbx">
            <node concept="3cpWs6" id="f9QWLPwAZP" role="3cqZAp">
              <node concept="10Nm6u" id="f9QWLPwAZQ" role="3cqZAk" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="f9QWLPwAZS" role="3cqZAp">
          <node concept="3cpWsn" id="f9QWLPwAZR" role="3cpWs9">
            <property role="TrG5h" value="models" />
            <node concept="3uibUv" id="f9QWLPwAZT" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="3uibUv" id="f9QWLPwAZU" role="11_B2D">
                <ref role="3uigEE" to="mhbf:~SModel" resolve="SModel" />
              </node>
            </node>
            <node concept="2ShNRf" id="f9QWLPwBqQ" role="33vP2m">
              <node concept="1pGfFk" id="f9QWLPwBqV" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~ArrayList.&lt;init&gt;()" resolve="ArrayList" />
                <node concept="3uibUv" id="f9QWLPwBqW" role="1pMfVU">
                  <ref role="3uigEE" to="mhbf:~SModel" resolve="SModel" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="f9QWLPwAZX" role="3cqZAp">
          <node concept="2OqwBi" id="f9QWLPwBvl" role="3clFbG">
            <node concept="37vLTw" id="f9QWLPwBqZ" role="2Oq$k0">
              <ref role="3cqZAo" node="f9QWLPwAZR" resolve="models" />
            </node>
            <node concept="liA8E" id="f9QWLPwBvm" role="2OqNvi">
              <ref role="37wK5l" to="33ny:~List.add(java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="f9QWLPwBvn" role="37wK5m">
                <ref role="3cqZAo" node="f9QWLPwAZF" resolve="model" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="f9QWLPwB00" role="3cqZAp">
          <node concept="2ZW3vV" id="f9QWLPwB03" role="3clFbw">
            <node concept="37vLTw" id="f9QWLPwB01" role="2ZW6bz">
              <ref role="3cqZAo" node="f9QWLPwAZF" resolve="model" />
            </node>
            <node concept="3uibUv" id="f9QWLPwB02" role="2ZW6by">
              <ref role="3uigEE" to="w1kd:~SModelInternal" resolve="SModelInternal" />
            </node>
          </node>
          <node concept="3clFbS" id="f9QWLPwB05" role="3clFbx">
            <node concept="1DcWWT" id="f9QWLPwB06" role="3cqZAp">
              <node concept="2OqwBi" id="f9QWLPwBrd" role="1DdaDG">
                <node concept="1eOMI4" id="f9QWLPwB0u" role="2Oq$k0">
                  <node concept="10QFUN" id="f9QWLPwB0r" role="1eOMHV">
                    <node concept="37vLTw" id="f9QWLPwB0s" role="10QFUP">
                      <ref role="3cqZAo" node="f9QWLPwAZF" resolve="model" />
                    </node>
                    <node concept="3uibUv" id="f9QWLPwB0t" role="10QFUM">
                      <ref role="3uigEE" to="w1kd:~SModelInternal" resolve="SModelInternal" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="f9QWLPwBre" role="2OqNvi">
                  <ref role="37wK5l" to="w1kd:~SModelInternal.getModelImports()" resolve="getModelImports" />
                </node>
              </node>
              <node concept="3cpWsn" id="f9QWLPwB0n" role="1Duv9x">
                <property role="TrG5h" value="ref" />
                <node concept="3uibUv" id="f9QWLPwB0p" role="1tU5fm">
                  <ref role="3uigEE" to="mhbf:~SModelReference" resolve="SModelReference" />
                </node>
              </node>
              <node concept="3clFbS" id="f9QWLPwB08" role="2LFqv$">
                <node concept="3cpWs8" id="f9QWLPwB0a" role="3cqZAp">
                  <node concept="3cpWsn" id="f9QWLPwB09" role="3cpWs9">
                    <property role="TrG5h" value="imported" />
                    <node concept="3uibUv" id="f9QWLPwB0b" role="1tU5fm">
                      <ref role="3uigEE" to="mhbf:~SModel" resolve="SModel" />
                    </node>
                    <node concept="2OqwBi" id="f9QWLPwBvx" role="33vP2m">
                      <node concept="37vLTw" id="f9QWLPwBrh" role="2Oq$k0">
                        <ref role="3cqZAo" node="f9QWLPwB0n" resolve="ref" />
                      </node>
                      <node concept="liA8E" id="f9QWLPwBvy" role="2OqNvi">
                        <ref role="37wK5l" to="mhbf:~SModelReference.resolve(org.jetbrains.mps.openapi.module.SRepository)" resolve="resolve" />
                        <node concept="2OqwBi" id="f9QWLPwBCR" role="37wK5m">
                          <node concept="37vLTw" id="f9QWLPwBC2" role="2Oq$k0">
                            <ref role="3cqZAo" node="f9QWLPwAZF" resolve="model" />
                          </node>
                          <node concept="liA8E" id="f9QWLPwBCS" role="2OqNvi">
                            <ref role="37wK5l" to="mhbf:~SModel.getRepository()" resolve="getRepository" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbJ" id="f9QWLPwB0e" role="3cqZAp">
                  <node concept="3y3z36" id="f9QWLPwB0f" role="3clFbw">
                    <node concept="37vLTw" id="f9QWLPwB0g" role="3uHU7B">
                      <ref role="3cqZAo" node="f9QWLPwB09" resolve="imported" />
                    </node>
                    <node concept="10Nm6u" id="f9QWLPwB0h" role="3uHU7w" />
                  </node>
                  <node concept="3clFbS" id="f9QWLPwB0j" role="3clFbx">
                    <node concept="3clFbF" id="f9QWLPwB0k" role="3cqZAp">
                      <node concept="2OqwBi" id="f9QWLPwBxQ" role="3clFbG">
                        <node concept="37vLTw" id="f9QWLPwBrm" role="2Oq$k0">
                          <ref role="3cqZAo" node="f9QWLPwAZR" resolve="models" />
                        </node>
                        <node concept="liA8E" id="f9QWLPwBxR" role="2OqNvi">
                          <ref role="37wK5l" to="33ny:~List.add(java.lang.Object)" resolve="add" />
                          <node concept="37vLTw" id="f9QWLPwBxS" role="37wK5m">
                            <ref role="3cqZAo" node="f9QWLPwB09" resolve="imported" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="f9QWLPwB0v" role="3cqZAp">
          <node concept="37vLTw" id="f9QWLPwB19" role="1DdaDG">
            <ref role="3cqZAo" node="f9QWLPwAZR" resolve="models" />
          </node>
          <node concept="3cpWsn" id="f9QWLPwB16" role="1Duv9x">
            <property role="TrG5h" value="m" />
            <node concept="3uibUv" id="f9QWLPwB18" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SModel" resolve="SModel" />
            </node>
          </node>
          <node concept="3clFbS" id="f9QWLPwB0x" role="2LFqv$">
            <node concept="1DcWWT" id="f9QWLPwB0y" role="3cqZAp">
              <node concept="1rXfSq" id="f9QWLPwB14" role="1DdaDG">
                <ref role="37wK5l" node="f9QWLPwB1P" resolve="elements" />
                <node concept="37vLTw" id="f9QWLPwB15" role="37wK5m">
                  <ref role="3cqZAo" node="f9QWLPwB16" resolve="m" />
                </node>
              </node>
              <node concept="3cpWsn" id="f9QWLPwB11" role="1Duv9x">
                <property role="TrG5h" value="other" />
                <node concept="3uibUv" id="f9QWLPwB13" role="1tU5fm">
                  <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
                </node>
              </node>
              <node concept="3clFbS" id="f9QWLPwB0$" role="2LFqv$">
                <node concept="3clFbJ" id="f9QWLPwB0_" role="3cqZAp">
                  <node concept="1Wc70l" id="f9QWLPwB0A" role="3clFbw">
                    <node concept="3y3z36" id="f9QWLPwB0B" role="3uHU7B">
                      <node concept="37vLTw" id="f9QWLPwB0C" role="3uHU7B">
                        <ref role="3cqZAo" node="f9QWLPwB11" resolve="other" />
                      </node>
                      <node concept="37vLTw" id="f9QWLPwB0D" role="3uHU7w">
                        <ref role="3cqZAo" node="f9QWLPwAZi" resolve="element" />
                      </node>
                    </node>
                    <node concept="2OqwBi" id="f9QWLPwBy7" role="3uHU7w">
                      <node concept="37vLTw" id="f9QWLPwBrr" role="2Oq$k0">
                        <ref role="3cqZAo" node="f9QWLPwAZt" resolve="name" />
                      </node>
                      <node concept="liA8E" id="f9QWLPwBy8" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                        <node concept="2OqwBi" id="f9QWLPwBD2" role="37wK5m">
                          <node concept="37vLTw" id="f9QWLPwBC6" role="2Oq$k0">
                            <ref role="3cqZAo" node="f9QWLPwB11" resolve="other" />
                          </node>
                          <node concept="liA8E" id="f9QWLPwBD3" role="2OqNvi">
                            <ref role="37wK5l" to="mhbf:~SNode.getName()" resolve="getName" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbS" id="f9QWLPwB0H" role="3clFbx">
                    <node concept="3clFbJ" id="f9QWLPwB0I" role="3cqZAp">
                      <node concept="3clFbC" id="f9QWLPwB0J" role="3clFbw">
                        <node concept="37vLTw" id="f9QWLPwB0K" role="3uHU7B">
                          <ref role="3cqZAo" node="f9QWLPwB16" resolve="m" />
                        </node>
                        <node concept="37vLTw" id="f9QWLPwB0L" role="3uHU7w">
                          <ref role="3cqZAo" node="f9QWLPwAZF" resolve="model" />
                        </node>
                      </node>
                      <node concept="3clFbS" id="f9QWLPwB0N" role="3clFbx">
                        <node concept="3cpWs6" id="f9QWLPwB0O" role="3cqZAp">
                          <node concept="3cpWs3" id="f9QWLPwB0P" role="3cqZAk">
                            <node concept="Xl_RD" id="f9QWLPwB0Q" role="3uHU7B">
                              <property role="Xl_RC" value="Another element is already named " />
                            </node>
                            <node concept="37vLTw" id="f9QWLPwB0R" role="3uHU7w">
                              <ref role="3cqZAo" node="f9QWLPwAZt" resolve="name" />
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="3cpWs6" id="f9QWLPwB0S" role="3cqZAp">
                      <node concept="3cpWs3" id="f9QWLPwB0T" role="3cqZAk">
                        <node concept="3cpWs3" id="f9QWLPwB0U" role="3uHU7B">
                          <node concept="3cpWs3" id="f9QWLPwB0V" role="3uHU7B">
                            <node concept="Xl_RD" id="f9QWLPwB0W" role="3uHU7B">
                              <property role="Xl_RC" value="Model " />
                            </node>
                            <node concept="2OqwBi" id="f9QWLPwBCo" role="3uHU7w">
                              <node concept="2OqwBi" id="f9QWLPwByr" role="2Oq$k0">
                                <node concept="37vLTw" id="f9QWLPwBrC" role="2Oq$k0">
                                  <ref role="3cqZAo" node="f9QWLPwB16" resolve="m" />
                                </node>
                                <node concept="liA8E" id="f9QWLPwBys" role="2OqNvi">
                                  <ref role="37wK5l" to="mhbf:~SModel.getName()" resolve="getName" />
                                </node>
                              </node>
                              <node concept="liA8E" id="f9QWLPwBCp" role="2OqNvi">
                                <ref role="37wK5l" to="mhbf:~SModelName.getSimpleName()" resolve="getSimpleName" />
                              </node>
                            </node>
                          </node>
                          <node concept="Xl_RD" id="f9QWLPwB0Z" role="3uHU7w">
                            <property role="Xl_RC" value=" already has an element named " />
                          </node>
                        </node>
                        <node concept="37vLTw" id="f9QWLPwB10" role="3uHU7w">
                          <ref role="3cqZAo" node="f9QWLPwAZt" resolve="name" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="f9QWLPwB1a" role="3cqZAp">
          <node concept="10Nm6u" id="f9QWLPwB1b" role="3cqZAk" />
        </node>
      </node>
      <node concept="3Tm1VV" id="f9QWLPwB1c" role="1B3o_S" />
      <node concept="3uibUv" id="f9QWLPwB1d" role="3clF45">
        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
      </node>
      <node concept="P$JXv" id="f9QWLPwB1e" role="lGtFl">
        <node concept="1PaTwC" id="f9QWLPwB1f" role="1Vez_I">
          <node concept="3oM_SD" id="f9QWLPwB1g" role="1PaTwD">
            <property role="3oM_SC" value="" />
          </node>
        </node>
        <node concept="1PaTwC" id="f9QWLPwB2V" role="1Vez_I">
          <node concept="3oM_SD" id="f9QWLPwB2W" role="1PaTwD">
            <property role="3oM_SC" value="Why" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB2X" role="1PaTwD">
            <property role="3oM_SC" value="the" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB2Y" role="1PaTwD">
            <property role="3oM_SC" value="name" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB2Z" role="1PaTwD">
            <property role="3oM_SC" value="of" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB30" role="1PaTwD">
            <property role="3oM_SC" value="the" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB31" role="1PaTwD">
            <property role="3oM_SC" value="element" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB32" role="1PaTwD">
            <property role="3oM_SC" value="is" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB33" role="1PaTwD">
            <property role="3oM_SC" value="not" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB34" role="1PaTwD">
            <property role="3oM_SC" value="unique," />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB35" role="1PaTwD">
            <property role="3oM_SC" value="or" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB36" role="1PaTwD">
            <property role="3oM_SC" value="null" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB37" role="1PaTwD">
            <property role="3oM_SC" value="if" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB38" role="1PaTwD">
            <property role="3oM_SC" value="it" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB39" role="1PaTwD">
            <property role="3oM_SC" value="is." />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3a" role="1PaTwD">
            <property role="3oM_SC" value="Only" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3b" role="1PaTwD">
            <property role="3oM_SC" value="elements" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3c" role="1PaTwD">
            <property role="3oM_SC" value="directly" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3d" role="1PaTwD">
            <property role="3oM_SC" value="in" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3e" role="1PaTwD">
            <property role="3oM_SC" value="a" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3f" role="1PaTwD">
            <property role="3oM_SC" value="file" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3g" role="1PaTwD">
            <property role="3oM_SC" value="count." />
          </node>
        </node>
      </node>
    </node>
    <node concept="2YIFZL" id="f9QWLPwB1h" role="jymVt">
      <property role="TrG5h" value="isElement" />
      <node concept="37vLTG" id="f9QWLPwB1i" role="3clF46">
        <property role="TrG5h" value="node" />
        <node concept="3uibUv" id="f9QWLPwB1j" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="f9QWLPwB1k" role="3clF47">
        <node concept="3cpWs8" id="f9QWLPwB1m" role="3cqZAp">
          <node concept="3cpWsn" id="f9QWLPwB1l" role="3cpWs9">
            <property role="TrG5h" value="parent" />
            <node concept="3uibUv" id="f9QWLPwB1n" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="2OqwBi" id="f9QWLPwByA" role="33vP2m">
              <node concept="37vLTw" id="f9QWLPwBrG" role="2Oq$k0">
                <ref role="3cqZAo" node="f9QWLPwB1i" resolve="node" />
              </node>
              <node concept="liA8E" id="f9QWLPwByB" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="f9QWLPwB1p" role="3cqZAp">
          <node concept="22lmx$" id="f9QWLPwB1q" role="3cqZAk">
            <node concept="3clFbC" id="f9QWLPwB1r" role="3uHU7B">
              <node concept="37vLTw" id="f9QWLPwB1s" role="3uHU7B">
                <ref role="3cqZAo" node="f9QWLPwB1l" resolve="parent" />
              </node>
              <node concept="10Nm6u" id="f9QWLPwB1t" role="3uHU7w" />
            </node>
            <node concept="1eOMI4" id="f9QWLPwB1$" role="3uHU7w">
              <node concept="1Wc70l" id="f9QWLPwB1u" role="1eOMHV">
                <node concept="3clFbC" id="f9QWLPwB1v" role="3uHU7B">
                  <node concept="2OqwBi" id="f9QWLPwByM" role="3uHU7B">
                    <node concept="37vLTw" id="f9QWLPwBrK" role="2Oq$k0">
                      <ref role="3cqZAo" node="f9QWLPwB1l" resolve="parent" />
                    </node>
                    <node concept="liA8E" id="f9QWLPwByN" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
                    </node>
                  </node>
                  <node concept="10Nm6u" id="f9QWLPwB1x" role="3uHU7w" />
                </node>
                <node concept="1rXfSq" id="f9QWLPwB1y" role="3uHU7w">
                  <ref role="37wK5l" node="f9QWLPwB1E" resolve="isFile" />
                  <node concept="37vLTw" id="f9QWLPwB1z" role="37wK5m">
                    <ref role="3cqZAo" node="f9QWLPwB1l" resolve="parent" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="f9QWLPwB1_" role="1B3o_S" />
      <node concept="10P_77" id="f9QWLPwB1A" role="3clF45" />
      <node concept="P$JXv" id="f9QWLPwB1B" role="lGtFl">
        <node concept="1PaTwC" id="f9QWLPwB1C" role="1Vez_I">
          <node concept="3oM_SD" id="f9QWLPwB1D" role="1PaTwD">
            <property role="3oM_SC" value="" />
          </node>
        </node>
        <node concept="1PaTwC" id="f9QWLPwB3h" role="1Vez_I">
          <node concept="3oM_SD" id="f9QWLPwB3i" role="1PaTwD">
            <property role="3oM_SC" value="An" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3j" role="1PaTwD">
            <property role="3oM_SC" value="element:" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3k" role="1PaTwD">
            <property role="3oM_SC" value="a" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3l" role="1PaTwD">
            <property role="3oM_SC" value="root," />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3m" role="1PaTwD">
            <property role="3oM_SC" value="or" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3n" role="1PaTwD">
            <property role="3oM_SC" value="a" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3o" role="1PaTwD">
            <property role="3oM_SC" value="direct" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3p" role="1PaTwD">
            <property role="3oM_SC" value="child" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3q" role="1PaTwD">
            <property role="3oM_SC" value="of" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3r" role="1PaTwD">
            <property role="3oM_SC" value="an" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3s" role="1PaTwD">
            <property role="3oM_SC" value="arqn" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3t" role="1PaTwD">
            <property role="3oM_SC" value="file." />
          </node>
        </node>
      </node>
    </node>
    <node concept="2YIFZL" id="f9QWLPwB1E" role="jymVt">
      <property role="TrG5h" value="isFile" />
      <node concept="37vLTG" id="f9QWLPwB1F" role="3clF46">
        <property role="TrG5h" value="node" />
        <node concept="3uibUv" id="f9QWLPwB1G" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="f9QWLPwB1H" role="3clF47">
        <node concept="3cpWs6" id="f9QWLPwB1I" role="3cqZAp">
          <node concept="2OqwBi" id="f9QWLPwBs0" role="3cqZAk">
            <node concept="Xl_RD" id="f9QWLPwB1K" role="2Oq$k0">
              <property role="Xl_RC" value="ElementFile" />
            </node>
            <node concept="liA8E" id="f9QWLPwBs1" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
              <node concept="2OqwBi" id="f9QWLPwBDl" role="37wK5m">
                <node concept="2OqwBi" id="f9QWLPwBCF" role="2Oq$k0">
                  <node concept="37vLTw" id="f9QWLPwByY" role="2Oq$k0">
                    <ref role="3cqZAo" node="f9QWLPwB1F" resolve="node" />
                  </node>
                  <node concept="liA8E" id="f9QWLPwBCG" role="2OqNvi">
                    <ref role="37wK5l" to="mhbf:~SNode.getConcept()" resolve="getConcept" />
                  </node>
                </node>
                <node concept="liA8E" id="f9QWLPwBDm" role="2OqNvi">
                  <ref role="37wK5l" to="c17a:~SAbstractConcept.getName()" resolve="getName" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="f9QWLPwB1N" role="1B3o_S" />
      <node concept="10P_77" id="f9QWLPwB1O" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="f9QWLPwB1P" role="jymVt">
      <property role="TrG5h" value="elements" />
      <node concept="37vLTG" id="f9QWLPwB1Q" role="3clF46">
        <property role="TrG5h" value="model" />
        <node concept="3uibUv" id="f9QWLPwB1R" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SModel" resolve="SModel" />
        </node>
      </node>
      <node concept="3clFbS" id="f9QWLPwB1S" role="3clF47">
        <node concept="3cpWs8" id="f9QWLPwB1U" role="3cqZAp">
          <node concept="3cpWsn" id="f9QWLPwB1T" role="3cpWs9">
            <property role="TrG5h" value="result" />
            <node concept="3uibUv" id="f9QWLPwB1V" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="3uibUv" id="f9QWLPwB1W" role="11_B2D">
                <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
              </node>
            </node>
            <node concept="2ShNRf" id="f9QWLPwBs4" role="33vP2m">
              <node concept="1pGfFk" id="f9QWLPwBs9" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~ArrayList.&lt;init&gt;()" resolve="ArrayList" />
                <node concept="3uibUv" id="f9QWLPwBsa" role="1pMfVU">
                  <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="f9QWLPwB1Z" role="3cqZAp">
          <node concept="2OqwBi" id="f9QWLPwBz9" role="1DdaDG">
            <node concept="37vLTw" id="f9QWLPwBsd" role="2Oq$k0">
              <ref role="3cqZAo" node="f9QWLPwB1Q" resolve="model" />
            </node>
            <node concept="liA8E" id="f9QWLPwBza" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SModel.getRootNodes()" resolve="getRootNodes" />
            </node>
          </node>
          <node concept="3cpWsn" id="f9QWLPwB2m" role="1Duv9x">
            <property role="TrG5h" value="root" />
            <node concept="3uibUv" id="f9QWLPwB2o" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
          </node>
          <node concept="3clFbS" id="f9QWLPwB21" role="2LFqv$">
            <node concept="3clFbJ" id="f9QWLPwB22" role="3cqZAp">
              <node concept="1rXfSq" id="f9QWLPwB23" role="3clFbw">
                <ref role="37wK5l" node="f9QWLPwB1E" resolve="isFile" />
                <node concept="37vLTw" id="f9QWLPwB24" role="37wK5m">
                  <ref role="3cqZAo" node="f9QWLPwB2m" resolve="root" />
                </node>
              </node>
              <node concept="9aQIb" id="f9QWLPwB2h" role="9aQIa">
                <node concept="3clFbS" id="f9QWLPwB2i" role="9aQI4">
                  <node concept="3clFbF" id="f9QWLPwB2j" role="3cqZAp">
                    <node concept="2OqwBi" id="f9QWLPwB_t" role="3clFbG">
                      <node concept="37vLTw" id="f9QWLPwBsh" role="2Oq$k0">
                        <ref role="3cqZAo" node="f9QWLPwB1T" resolve="result" />
                      </node>
                      <node concept="liA8E" id="f9QWLPwB_u" role="2OqNvi">
                        <ref role="37wK5l" to="33ny:~List.add(java.lang.Object)" resolve="add" />
                        <node concept="37vLTw" id="f9QWLPwB_v" role="37wK5m">
                          <ref role="3cqZAo" node="f9QWLPwB2m" resolve="root" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="f9QWLPwB26" role="3clFbx">
                <node concept="1DcWWT" id="f9QWLPwB27" role="3cqZAp">
                  <node concept="2OqwBi" id="f9QWLPwB_D" role="1DdaDG">
                    <node concept="37vLTw" id="f9QWLPwBsm" role="2Oq$k0">
                      <ref role="3cqZAo" node="f9QWLPwB2m" resolve="root" />
                    </node>
                    <node concept="liA8E" id="f9QWLPwB_E" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getChildren()" resolve="getChildren" />
                    </node>
                  </node>
                  <node concept="3cpWsn" id="f9QWLPwB2d" role="1Duv9x">
                    <property role="TrG5h" value="child" />
                    <node concept="3uibUv" id="f9QWLPwB2f" role="1tU5fm">
                      <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
                    </node>
                  </node>
                  <node concept="3clFbS" id="f9QWLPwB29" role="2LFqv$">
                    <node concept="3clFbF" id="f9QWLPwB2a" role="3cqZAp">
                      <node concept="2OqwBi" id="f9QWLPwBBX" role="3clFbG">
                        <node concept="37vLTw" id="f9QWLPwBsq" role="2Oq$k0">
                          <ref role="3cqZAo" node="f9QWLPwB1T" resolve="result" />
                        </node>
                        <node concept="liA8E" id="f9QWLPwBBY" role="2OqNvi">
                          <ref role="37wK5l" to="33ny:~List.add(java.lang.Object)" resolve="add" />
                          <node concept="37vLTw" id="f9QWLPwBBZ" role="37wK5m">
                            <ref role="3cqZAo" node="f9QWLPwB2d" resolve="child" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="f9QWLPwB2q" role="3cqZAp">
          <node concept="37vLTw" id="f9QWLPwB2r" role="3cqZAk">
            <ref role="3cqZAo" node="f9QWLPwB1T" resolve="result" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="f9QWLPwB2s" role="1B3o_S" />
      <node concept="3uibUv" id="f9QWLPwB2t" role="3clF45">
        <ref role="3uigEE" to="33ny:~List" resolve="List" />
        <node concept="3uibUv" id="f9QWLPwB2u" role="11_B2D">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="P$JXv" id="f9QWLPwB2v" role="lGtFl">
        <node concept="1PaTwC" id="f9QWLPwB2w" role="1Vez_I">
          <node concept="3oM_SD" id="f9QWLPwB2x" role="1PaTwD">
            <property role="3oM_SC" value="" />
          </node>
        </node>
        <node concept="1PaTwC" id="f9QWLPwB3u" role="1Vez_I">
          <node concept="3oM_SD" id="f9QWLPwB3v" role="1PaTwD">
            <property role="3oM_SC" value="The" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3w" role="1PaTwD">
            <property role="3oM_SC" value="elements" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3x" role="1PaTwD">
            <property role="3oM_SC" value="of" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3y" role="1PaTwD">
            <property role="3oM_SC" value="a" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3z" role="1PaTwD">
            <property role="3oM_SC" value="model:" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3$" role="1PaTwD">
            <property role="3oM_SC" value="the" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3_" role="1PaTwD">
            <property role="3oM_SC" value="contents" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3A" role="1PaTwD">
            <property role="3oM_SC" value="of" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3B" role="1PaTwD">
            <property role="3oM_SC" value="its" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3C" role="1PaTwD">
            <property role="3oM_SC" value="files," />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3D" role="1PaTwD">
            <property role="3oM_SC" value="and" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3E" role="1PaTwD">
            <property role="3oM_SC" value="roots" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3F" role="1PaTwD">
            <property role="3oM_SC" value="that" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3G" role="1PaTwD">
            <property role="3oM_SC" value="are" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3H" role="1PaTwD">
            <property role="3oM_SC" value="no" />
          </node>
          <node concept="3oM_SD" id="f9QWLPwB3I" role="1PaTwD">
            <property role="3oM_SC" value="file." />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="312cEu" id="1GWnhd9WZ7c">
    <property role="TrG5h" value="ElementChecks" />
    <node concept="3Tm1VV" id="1GWnhd9WZ7d" role="1B3o_S" />
    <node concept="3UR2Jj" id="1GWnhd9WZ8e" role="lGtFl">
      <node concept="1PaTwC" id="1GWnhd9WZ8f" role="1Vez_I">
        <node concept="3oM_SD" id="1GWnhd9WZ8g" role="1PaTwD">
          <property role="3oM_SC" value="" />
        </node>
      </node>
      <node concept="1PaTwC" id="1GWnhd9WZ8h" role="1Vez_I">
        <node concept="3oM_SD" id="1GWnhd9WZ8i" role="1PaTwD">
          <property role="3oM_SC" value="Finds" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8j" role="1PaTwD">
          <property role="3oM_SC" value="the" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8k" role="1PaTwD">
          <property role="3oM_SC" value="references" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8l" role="1PaTwD">
          <property role="3oM_SC" value="of" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8m" role="1PaTwD">
          <property role="3oM_SC" value="an" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8n" role="1PaTwD">
          <property role="3oM_SC" value="element" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8o" role="1PaTwD">
          <property role="3oM_SC" value="that" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8p" role="1PaTwD">
          <property role="3oM_SC" value="close" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8q" role="1PaTwD">
          <property role="3oM_SC" value="a" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8r" role="1PaTwD">
          <property role="3oM_SC" value="cycle" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8s" role="1PaTwD">
          <property role="3oM_SC" value="of" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8t" role="1PaTwD">
          <property role="3oM_SC" value="attack" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8u" role="1PaTwD">
          <property role="3oM_SC" value="steps," />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8v" role="1PaTwD">
          <property role="3oM_SC" value="threat" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8w" role="1PaTwD">
          <property role="3oM_SC" value="scenarios" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8x" role="1PaTwD">
          <property role="3oM_SC" value="and" />
        </node>
      </node>
      <node concept="1PaTwC" id="1GWnhd9WZ8y" role="1Vez_I">
        <node concept="3oM_SD" id="1GWnhd9WZ8z" role="1PaTwD">
          <property role="3oM_SC" value="controls." />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8$" role="1PaTwD">
          <property role="3oM_SC" value="The" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8_" role="1PaTwD">
          <property role="3oM_SC" value="arqn" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8A" role="1PaTwD">
          <property role="3oM_SC" value="plugin" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8B" role="1PaTwD">
          <property role="3oM_SC" value="computes" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8C" role="1PaTwD">
          <property role="3oM_SC" value="them" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8D" role="1PaTwD">
          <property role="3oM_SC" value="(language" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8E" role="1PaTwD">
          <property role="3oM_SC" value="design" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8F" role="1PaTwD">
          <property role="3oM_SC" value="§8a);" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8G" role="1PaTwD">
          <property role="3oM_SC" value="without" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8H" role="1PaTwD">
          <property role="3oM_SC" value="it" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8I" role="1PaTwD">
          <property role="3oM_SC" value="nothing" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8J" role="1PaTwD">
          <property role="3oM_SC" value="is" />
        </node>
        <node concept="3oM_SD" id="1GWnhd9WZ8K" role="1PaTwD">
          <property role="3oM_SC" value="reported." />
        </node>
      </node>
    </node>
    <node concept="2YIFZL" id="1GWnhd9WZ7e" role="jymVt">
      <property role="TrG5h" value="problems" />
      <node concept="37vLTG" id="1GWnhd9WZ7f" role="3clF46">
        <property role="TrG5h" value="element" />
        <node concept="3uibUv" id="1GWnhd9WZ7g" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="1GWnhd9WZ7h" role="3clF47">
        <node concept="3cpWs8" id="1GWnhd9WZ7j" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9WZ7i" role="3cpWs9">
            <property role="TrG5h" value="out" />
            <node concept="3uibUv" id="1GWnhd9WZ7k" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~Map" resolve="Map" />
              <node concept="3uibUv" id="1GWnhd9WZ7l" role="11_B2D">
                <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
              </node>
              <node concept="3uibUv" id="1GWnhd9WZ7m" role="11_B2D">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
            <node concept="2ShNRf" id="1GWnhd9WZyU" role="33vP2m">
              <node concept="1pGfFk" id="1GWnhd9WZyY" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~LinkedHashMap.&lt;init&gt;()" resolve="LinkedHashMap" />
                <node concept="3uibUv" id="1GWnhd9WZyZ" role="1pMfVU">
                  <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
                </node>
                <node concept="3uibUv" id="1GWnhd9WZz0" role="1pMfVU">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="1GWnhd9WZ7r" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9WZ7q" role="3cpWs9">
            <property role="TrG5h" value="values" />
            <node concept="3uibUv" id="1GWnhd9WZ7s" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="1GWnhd9WZC4" role="33vP2m">
              <node concept="2YIFZM" id="1GWnhd9WZzb" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="1GWnhd9WZC5" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="1GWnhd9WZC6" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.values" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="1GWnhd9WZ7w" role="3cqZAp">
          <node concept="3fqX7Q" id="1GWnhd9WZ7x" role="3clFbw">
            <node concept="1eOMI4" id="1GWnhd9WZ7_" role="3fr31v">
              <node concept="2ZW3vV" id="1GWnhd9WZ7$" role="1eOMHV">
                <node concept="37vLTw" id="1GWnhd9WZ7y" role="2ZW6bz">
                  <ref role="3cqZAo" node="1GWnhd9WZ7q" resolve="values" />
                </node>
                <node concept="3uibUv" id="1GWnhd9WZ7z" role="2ZW6by">
                  <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="1GWnhd9WZ7B" role="3clFbx">
            <node concept="3cpWs6" id="1GWnhd9WZ7C" role="3cqZAp">
              <node concept="37vLTw" id="1GWnhd9WZ7D" role="3cqZAk">
                <ref role="3cqZAo" node="1GWnhd9WZ7i" resolve="out" />
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="1GWnhd9WZ7E" role="3cqZAp">
          <node concept="2YIFZM" id="1GWnhd9WZze" role="1DdaDG">
            <ref role="1Pybhc" to="mhbf:~SNodeUtil" resolve="SNodeUtil" />
            <ref role="37wK5l" to="mhbf:~SNodeUtil.getDescendants(org.jetbrains.mps.openapi.model.SNode)" resolve="getDescendants" />
            <node concept="37vLTw" id="1GWnhd9WZzf" role="37wK5m">
              <ref role="3cqZAo" node="1GWnhd9WZ7f" resolve="element" />
            </node>
          </node>
          <node concept="3cpWsn" id="1GWnhd9WZ83" role="1Duv9x">
            <property role="TrG5h" value="node" />
            <node concept="3uibUv" id="1GWnhd9WZ85" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
          </node>
          <node concept="3clFbS" id="1GWnhd9WZ7G" role="2LFqv$">
            <node concept="3cpWs8" id="1GWnhd9WZ7I" role="3cqZAp">
              <node concept="3cpWsn" id="1GWnhd9WZ7H" role="3cpWs9">
                <property role="TrG5h" value="cycle" />
                <node concept="3uibUv" id="1GWnhd9WZ7J" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
                <node concept="2OqwBi" id="1GWnhd9WZzt" role="33vP2m">
                  <node concept="1eOMI4" id="1GWnhd9WZ7O" role="2Oq$k0">
                    <node concept="10QFUN" id="1GWnhd9WZ7L" role="1eOMHV">
                      <node concept="37vLTw" id="1GWnhd9WZ7M" role="10QFUP">
                        <ref role="3cqZAo" node="1GWnhd9WZ7q" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="1GWnhd9WZ7N" role="10QFUM">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                  <node concept="liA8E" id="1GWnhd9WZzu" role="2OqNvi">
                    <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                    <node concept="37vLTw" id="1GWnhd9WZzv" role="37wK5m">
                      <ref role="3cqZAo" node="1GWnhd9WZ83" resolve="node" />
                    </node>
                    <node concept="Xl_RD" id="1GWnhd9WZzw" role="37wK5m">
                      <property role="Xl_RC" value="cycle" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="1GWnhd9WZ7R" role="3cqZAp">
              <node concept="3y3z36" id="1GWnhd9WZ7S" role="3clFbw">
                <node concept="37vLTw" id="1GWnhd9WZ7T" role="3uHU7B">
                  <ref role="3cqZAo" node="1GWnhd9WZ7H" resolve="cycle" />
                </node>
                <node concept="10Nm6u" id="1GWnhd9WZ7U" role="3uHU7w" />
              </node>
              <node concept="3clFbS" id="1GWnhd9WZ7W" role="3clFbx">
                <node concept="3clFbF" id="1GWnhd9WZ7X" role="3cqZAp">
                  <node concept="2OqwBi" id="1GWnhd9WZFQ" role="3clFbG">
                    <node concept="37vLTw" id="1GWnhd9WZzz" role="2Oq$k0">
                      <ref role="3cqZAo" node="1GWnhd9WZ7i" resolve="out" />
                    </node>
                    <node concept="liA8E" id="1GWnhd9WZFR" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~Map.put(java.lang.Object,java.lang.Object)" resolve="put" />
                      <node concept="37vLTw" id="1GWnhd9WZFS" role="37wK5m">
                        <ref role="3cqZAo" node="1GWnhd9WZ83" resolve="node" />
                      </node>
                      <node concept="3cpWs3" id="1GWnhd9WZFT" role="37wK5m">
                        <node concept="Xl_RD" id="1GWnhd9WZFU" role="3uHU7B">
                          <property role="Xl_RC" value="Cycle: " />
                        </node>
                        <node concept="37vLTw" id="1GWnhd9WZFV" role="3uHU7w">
                          <ref role="3cqZAo" node="1GWnhd9WZ7H" resolve="cycle" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="46nwAflIpV_" role="3cqZAp">
          <node concept="3cpWsn" id="46nwAflIpV$" role="3cpWs9">
            <property role="TrG5h" value="broken" />
            <node concept="3uibUv" id="46nwAflIpVA" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="46nwAflIqmn" role="33vP2m">
              <node concept="1eOMI4" id="46nwAflIpVF" role="2Oq$k0">
                <node concept="10QFUN" id="46nwAflIpVC" role="1eOMHV">
                  <node concept="37vLTw" id="46nwAflIpVD" role="10QFUP">
                    <ref role="3cqZAo" node="1GWnhd9WZ7q" resolve="values" />
                  </node>
                  <node concept="3uibUv" id="46nwAflIpVE" role="10QFUM">
                    <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                  </node>
                </node>
              </node>
              <node concept="liA8E" id="46nwAflIqmo" role="2OqNvi">
                <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                <node concept="37vLTw" id="46nwAflIqmp" role="37wK5m">
                  <ref role="3cqZAo" node="1GWnhd9WZ7f" resolve="element" />
                </node>
                <node concept="Xl_RD" id="46nwAflIqmq" role="37wK5m">
                  <property role="Xl_RC" value="brokenLinks" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="46nwAflIpVI" role="3cqZAp">
          <node concept="3y3z36" id="46nwAflIpVJ" role="3clFbw">
            <node concept="37vLTw" id="46nwAflIpVK" role="3uHU7B">
              <ref role="3cqZAo" node="46nwAflIpV$" resolve="broken" />
            </node>
            <node concept="10Nm6u" id="46nwAflIpVL" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="46nwAflIpVN" role="3clFbx">
            <node concept="3cpWs8" id="46nwAflIpVP" role="3cqZAp">
              <node concept="3cpWsn" id="46nwAflIpVO" role="3cpWs9">
                <property role="TrG5h" value="previous" />
                <node concept="3uibUv" id="46nwAflIpVQ" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
                <node concept="2OqwBi" id="46nwAflIqqx" role="33vP2m">
                  <node concept="37vLTw" id="46nwAflIqmt" role="2Oq$k0">
                    <ref role="3cqZAo" node="1GWnhd9WZ7i" resolve="out" />
                  </node>
                  <node concept="liA8E" id="46nwAflIqqy" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                    <node concept="37vLTw" id="46nwAflIqqz" role="37wK5m">
                      <ref role="3cqZAo" node="1GWnhd9WZ7f" resolve="element" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="46nwAflIpVT" role="3cqZAp">
              <node concept="2OqwBi" id="46nwAflIquj" role="3clFbG">
                <node concept="37vLTw" id="46nwAflIqmy" role="2Oq$k0">
                  <ref role="3cqZAo" node="1GWnhd9WZ7i" resolve="out" />
                </node>
                <node concept="liA8E" id="46nwAflIquk" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Map.put(java.lang.Object,java.lang.Object)" resolve="put" />
                  <node concept="37vLTw" id="46nwAflIqul" role="37wK5m">
                    <ref role="3cqZAo" node="1GWnhd9WZ7f" resolve="element" />
                  </node>
                  <node concept="3cpWs3" id="46nwAflIqum" role="37wK5m">
                    <node concept="3cpWs3" id="46nwAflIqun" role="3uHU7B">
                      <node concept="1eOMI4" id="46nwAflIquo" role="3uHU7B">
                        <node concept="3K4zz7" id="46nwAflIqup" role="1eOMHV">
                          <node concept="3clFbC" id="46nwAflIquq" role="3K4Cdx">
                            <node concept="37vLTw" id="46nwAflIqur" role="3uHU7B">
                              <ref role="3cqZAo" node="46nwAflIpVO" resolve="previous" />
                            </node>
                            <node concept="10Nm6u" id="46nwAflIqus" role="3uHU7w" />
                          </node>
                          <node concept="Xl_RD" id="46nwAflIqut" role="3K4E3e">
                            <property role="Xl_RC" value="" />
                          </node>
                          <node concept="3cpWs3" id="46nwAflIquu" role="3K4GZi">
                            <node concept="37vLTw" id="46nwAflIquv" role="3uHU7B">
                              <ref role="3cqZAo" node="46nwAflIpVO" resolve="previous" />
                            </node>
                            <node concept="Xl_RD" id="46nwAflIquw" role="3uHU7w">
                              <property role="Xl_RC" value="; " />
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="Xl_RD" id="46nwAflIqux" role="3uHU7w">
                        <property role="Xl_RC" value="Unresolved link: " />
                      </node>
                    </node>
                    <node concept="37vLTw" id="46nwAflIquy" role="3uHU7w">
                      <ref role="3cqZAo" node="46nwAflIpV$" resolve="broken" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="7PU2AjW0Cnl" role="3cqZAp">
          <node concept="3cpWsn" id="7PU2AjW0Cnk" role="3cpWs9">
            <property role="TrG5h" value="ruleProblems" />
            <node concept="3uibUv" id="7PU2AjW0Cnm" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="7PU2AjW0CsL" role="33vP2m">
              <node concept="1eOMI4" id="7PU2AjW0Cnr" role="2Oq$k0">
                <node concept="10QFUN" id="7PU2AjW0Cno" role="1eOMHV">
                  <node concept="37vLTw" id="7PU2AjW0Cnp" role="10QFUP">
                    <ref role="3cqZAo" node="1GWnhd9WZ7q" resolve="values" />
                  </node>
                  <node concept="3uibUv" id="7PU2AjW0Cnq" role="10QFUM">
                    <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                  </node>
                </node>
              </node>
              <node concept="liA8E" id="7PU2AjW0CsM" role="2OqNvi">
                <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                <node concept="37vLTw" id="7PU2AjW0CsN" role="37wK5m">
                  <ref role="3cqZAo" node="1GWnhd9WZ7f" resolve="element" />
                </node>
                <node concept="Xl_RD" id="7PU2AjW0CsO" role="37wK5m">
                  <property role="Xl_RC" value="problems" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="7PU2AjW0Cnu" role="3cqZAp">
          <node concept="3y3z36" id="7PU2AjW0Cnv" role="3clFbw">
            <node concept="37vLTw" id="7PU2AjW0Cnw" role="3uHU7B">
              <ref role="3cqZAo" node="7PU2AjW0Cnk" resolve="ruleProblems" />
            </node>
            <node concept="10Nm6u" id="7PU2AjW0Cnx" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="7PU2AjW0Cnz" role="3clFbx">
            <node concept="3cpWs8" id="7PU2AjW0Cn_" role="3cqZAp">
              <node concept="3cpWsn" id="7PU2AjW0Cn$" role="3cpWs9">
                <property role="TrG5h" value="previousProblems" />
                <node concept="3uibUv" id="7PU2AjW0CnA" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
                <node concept="2OqwBi" id="7PU2AjW0CwT" role="33vP2m">
                  <node concept="37vLTw" id="7PU2AjW0CsR" role="2Oq$k0">
                    <ref role="3cqZAo" node="1GWnhd9WZ7i" resolve="out" />
                  </node>
                  <node concept="liA8E" id="7PU2AjW0CwU" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                    <node concept="37vLTw" id="7PU2AjW0CwV" role="37wK5m">
                      <ref role="3cqZAo" node="1GWnhd9WZ7f" resolve="element" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="7PU2AjW0CnD" role="3cqZAp">
              <node concept="2OqwBi" id="7PU2AjW0C$F" role="3clFbG">
                <node concept="37vLTw" id="7PU2AjW0CsW" role="2Oq$k0">
                  <ref role="3cqZAo" node="1GWnhd9WZ7i" resolve="out" />
                </node>
                <node concept="liA8E" id="7PU2AjW0C$G" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Map.put(java.lang.Object,java.lang.Object)" resolve="put" />
                  <node concept="37vLTw" id="7PU2AjW0C$H" role="37wK5m">
                    <ref role="3cqZAo" node="1GWnhd9WZ7f" resolve="element" />
                  </node>
                  <node concept="3cpWs3" id="7PU2AjW0C$I" role="37wK5m">
                    <node concept="1eOMI4" id="7PU2AjW0C$J" role="3uHU7B">
                      <node concept="3K4zz7" id="7PU2AjW0C$K" role="1eOMHV">
                        <node concept="3clFbC" id="7PU2AjW0C$L" role="3K4Cdx">
                          <node concept="37vLTw" id="7PU2AjW0C$M" role="3uHU7B">
                            <ref role="3cqZAo" node="7PU2AjW0Cn$" resolve="previousProblems" />
                          </node>
                          <node concept="10Nm6u" id="7PU2AjW0C$N" role="3uHU7w" />
                        </node>
                        <node concept="Xl_RD" id="7PU2AjW0C$O" role="3K4E3e">
                          <property role="Xl_RC" value="" />
                        </node>
                        <node concept="3cpWs3" id="7PU2AjW0C$P" role="3K4GZi">
                          <node concept="37vLTw" id="7PU2AjW0C$Q" role="3uHU7B">
                            <ref role="3cqZAo" node="7PU2AjW0Cn$" resolve="previousProblems" />
                          </node>
                          <node concept="Xl_RD" id="7PU2AjW0C$R" role="3uHU7w">
                            <property role="Xl_RC" value="; " />
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="37vLTw" id="7PU2AjW0C$S" role="3uHU7w">
                      <ref role="3cqZAo" node="7PU2AjW0Cnk" resolve="ruleProblems" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="1GWnhd9WZ88" role="3cqZAp">
          <node concept="37vLTw" id="1GWnhd9WZ89" role="3cqZAk">
            <ref role="3cqZAo" node="1GWnhd9WZ7i" resolve="out" />
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="1GWnhd9WZ8a" role="1B3o_S" />
      <node concept="3uibUv" id="1GWnhd9WZ8b" role="3clF45">
        <ref role="3uigEE" to="33ny:~Map" resolve="Map" />
        <node concept="3uibUv" id="1GWnhd9WZ8c" role="11_B2D">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
        <node concept="3uibUv" id="1GWnhd9WZ8d" role="11_B2D">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
    </node>
    <node concept="2YIFZL" id="1nk9htSGR_h" role="jymVt">
      <property role="TrG5h" value="warnings" />
      <node concept="37vLTG" id="1nk9htSGR_i" role="3clF46">
        <property role="TrG5h" value="element" />
        <node concept="3uibUv" id="1nk9htSGR_j" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="1nk9htSGR_k" role="3clF47">
        <node concept="3cpWs8" id="1nk9htSGR_m" role="3cqZAp">
          <node concept="3cpWsn" id="1nk9htSGR_l" role="3cpWs9">
            <property role="TrG5h" value="out" />
            <node concept="3uibUv" id="1nk9htSGR_n" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~Map" resolve="Map" />
              <node concept="3uibUv" id="1nk9htSGR_o" role="11_B2D">
                <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
              </node>
              <node concept="3uibUv" id="1nk9htSGR_p" role="11_B2D">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
            <node concept="2ShNRf" id="1nk9htSGRAl" role="33vP2m">
              <node concept="1pGfFk" id="1nk9htSGRAp" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~LinkedHashMap.&lt;init&gt;()" resolve="LinkedHashMap" />
                <node concept="3uibUv" id="1nk9htSGRAq" role="1pMfVU">
                  <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
                </node>
                <node concept="3uibUv" id="1nk9htSGRAr" role="1pMfVU">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="1nk9htSGR_u" role="3cqZAp">
          <node concept="3cpWsn" id="1nk9htSGR_t" role="3cpWs9">
            <property role="TrG5h" value="values" />
            <node concept="3uibUv" id="1nk9htSGR_v" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="1nk9htSGRFn" role="33vP2m">
              <node concept="2YIFZM" id="1nk9htSGRAA" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="1nk9htSGRFo" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="1nk9htSGRFp" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.values" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="1nk9htSGR_z" role="3cqZAp">
          <node concept="2ZW3vV" id="1nk9htSGR_A" role="3clFbw">
            <node concept="37vLTw" id="1nk9htSGR_$" role="2ZW6bz">
              <ref role="3cqZAo" node="1nk9htSGR_t" resolve="values" />
            </node>
            <node concept="3uibUv" id="1nk9htSGR__" role="2ZW6by">
              <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
            </node>
          </node>
          <node concept="3clFbS" id="1nk9htSGR_C" role="3clFbx">
            <node concept="3cpWs8" id="1nk9htSGR_E" role="3cqZAp">
              <node concept="3cpWsn" id="1nk9htSGR_D" role="3cpWs9">
                <property role="TrG5h" value="warnings" />
                <node concept="3uibUv" id="1nk9htSGR_F" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
                <node concept="2OqwBi" id="1nk9htSGRAO" role="33vP2m">
                  <node concept="1eOMI4" id="1nk9htSGR_K" role="2Oq$k0">
                    <node concept="10QFUN" id="1nk9htSGR_H" role="1eOMHV">
                      <node concept="37vLTw" id="1nk9htSGR_I" role="10QFUP">
                        <ref role="3cqZAo" node="1nk9htSGR_t" resolve="values" />
                      </node>
                      <node concept="3uibUv" id="1nk9htSGR_J" role="10QFUM">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                  <node concept="liA8E" id="1nk9htSGRAP" role="2OqNvi">
                    <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                    <node concept="37vLTw" id="1nk9htSGRAQ" role="37wK5m">
                      <ref role="3cqZAo" node="1nk9htSGR_i" resolve="element" />
                    </node>
                    <node concept="Xl_RD" id="1nk9htSGRAR" role="37wK5m">
                      <property role="Xl_RC" value="warnings" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="1nk9htSGR_N" role="3cqZAp">
              <node concept="3y3z36" id="1nk9htSGR_O" role="3clFbw">
                <node concept="37vLTw" id="1nk9htSGR_P" role="3uHU7B">
                  <ref role="3cqZAo" node="1nk9htSGR_D" resolve="warnings" />
                </node>
                <node concept="10Nm6u" id="1nk9htSGR_Q" role="3uHU7w" />
              </node>
              <node concept="3clFbS" id="1nk9htSGR_S" role="3clFbx">
                <node concept="3clFbF" id="1nk9htSGR_T" role="3cqZAp">
                  <node concept="2OqwBi" id="1nk9htSGRJ9" role="3clFbG">
                    <node concept="37vLTw" id="1nk9htSGRAU" role="2Oq$k0">
                      <ref role="3cqZAo" node="1nk9htSGR_l" resolve="out" />
                    </node>
                    <node concept="liA8E" id="1nk9htSGRJa" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~Map.put(java.lang.Object,java.lang.Object)" resolve="put" />
                      <node concept="37vLTw" id="1nk9htSGRJb" role="37wK5m">
                        <ref role="3cqZAo" node="1nk9htSGR_i" resolve="element" />
                      </node>
                      <node concept="2OqwBi" id="1nk9htSGRJr" role="37wK5m">
                        <node concept="37vLTw" id="1nk9htSGRJf" role="2Oq$k0">
                          <ref role="3cqZAo" node="1nk9htSGR_D" resolve="warnings" />
                        </node>
                        <node concept="liA8E" id="1nk9htSGRJs" role="2OqNvi">
                          <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="1nk9htSGR_X" role="3cqZAp">
          <node concept="37vLTw" id="1nk9htSGR_Y" role="3cqZAk">
            <ref role="3cqZAo" node="1nk9htSGR_l" resolve="out" />
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="1nk9htSGR_Z" role="1B3o_S" />
      <node concept="3uibUv" id="1nk9htSGRA0" role="3clF45">
        <ref role="3uigEE" to="33ny:~Map" resolve="Map" />
        <node concept="3uibUv" id="1nk9htSGRA1" role="11_B2D">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
        <node concept="3uibUv" id="1nk9htSGRA2" role="11_B2D">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="1GWnhd9X1lx">
    <property role="TrG5h" value="check_ElementProblems" />
    <node concept="1YaCAy" id="1GWnhd9X1ly" role="1YuTPh">
      <property role="TrG5h" value="element" />
      <ref role="1YaFvo" to="rih5:4P1t5ufdlks" resolve="IArqnElement" />
    </node>
    <node concept="3clFbS" id="1GWnhd9X1lz" role="18ibNy">
      <node concept="1DcWWT" id="1GWnhd9X1lQ" role="3cqZAp">
        <node concept="2OqwBi" id="1GWnhd9X1qv" role="1DdaDG">
          <node concept="2YIFZM" id="1GWnhd9X1mi" role="2Oq$k0">
            <ref role="1Pybhc" node="1GWnhd9WZ7c" resolve="ElementChecks" />
            <ref role="37wK5l" node="1GWnhd9WZ7e" resolve="problems" />
            <node concept="1YBJjd" id="1GWnhd9X2Qy" role="37wK5m">
              <ref role="1YBMHb" node="1GWnhd9X1ly" resolve="element" />
            </node>
          </node>
          <node concept="liA8E" id="1GWnhd9X1qw" role="2OqNvi">
            <ref role="37wK5l" to="33ny:~Map.entrySet()" resolve="entrySet" />
          </node>
        </node>
        <node concept="3cpWsn" id="1GWnhd9X1lT" role="1Duv9x">
          <property role="TrG5h" value="cycle" />
          <node concept="3uibUv" id="1GWnhd9X1lV" role="1tU5fm">
            <ref role="3uigEE" to="33ny:~Map$Entry" resolve="Map.Entry" />
            <node concept="3uibUv" id="1GWnhd9X1lW" role="11_B2D">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="3uibUv" id="1GWnhd9X1lX" role="11_B2D">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
          </node>
        </node>
        <node concept="3clFbS" id="1GWnhd9X1lS" role="2LFqv$">
          <node concept="3cpWs8" id="1GWnhd9X1l$" role="3cqZAp">
            <node concept="3cpWsn" id="1GWnhd9X1l_" role="3cpWs9">
              <property role="TrG5h" value="message" />
              <node concept="3uibUv" id="1GWnhd9X1lA" role="1tU5fm">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
              <node concept="2OqwBi" id="1GWnhd9X2RE" role="33vP2m">
                <node concept="37vLTw" id="1GWnhd9X2QI" role="2Oq$k0">
                  <ref role="3cqZAo" node="1GWnhd9X1lT" resolve="cycle" />
                </node>
                <node concept="liA8E" id="1GWnhd9X2RF" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Map$Entry.getValue()" resolve="getValue" />
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbJ" id="1GWnhd9X1lD" role="3cqZAp">
            <node concept="3y3z36" id="1GWnhd9X1lE" role="3clFbw">
              <node concept="37vLTw" id="1GWnhd9X1lF" role="3uHU7B">
                <ref role="3cqZAo" node="1GWnhd9X1l_" resolve="message" />
              </node>
              <node concept="10Nm6u" id="1GWnhd9X1lG" role="3uHU7w" />
            </node>
            <node concept="3clFbS" id="1GWnhd9X1lH" role="3clFbx">
              <node concept="2MkqsV" id="1GWnhd9X1lI" role="3cqZAp">
                <node concept="37vLTw" id="1GWnhd9X1lJ" role="2MkJ7o">
                  <ref role="3cqZAo" node="1GWnhd9X1l_" resolve="message" />
                </node>
                <node concept="2OqwBi" id="1GWnhd9X4fU" role="1urrMF">
                  <node concept="37vLTw" id="1GWnhd9X4eY" role="2Oq$k0">
                    <ref role="3cqZAo" node="1GWnhd9X1lT" resolve="cycle" />
                  </node>
                  <node concept="liA8E" id="1GWnhd9X4fV" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Map$Entry.getKey()" resolve="getKey" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="1DcWWT" id="1nk9htSGUDb" role="3cqZAp">
        <node concept="2OqwBi" id="1nk9htSGUDc" role="1DdaDG">
          <node concept="2YIFZM" id="1nk9htSGUDd" role="2Oq$k0">
            <ref role="1Pybhc" node="1GWnhd9WZ7c" resolve="ElementChecks" />
            <ref role="37wK5l" node="1nk9htSGR_h" resolve="warnings" />
            <node concept="1YBJjd" id="1nk9htSGUDe" role="37wK5m">
              <ref role="1YBMHb" node="1GWnhd9X1ly" resolve="element" />
            </node>
          </node>
          <node concept="liA8E" id="1nk9htSGUDf" role="2OqNvi">
            <ref role="37wK5l" to="33ny:~Map.entrySet()" resolve="entrySet" />
          </node>
        </node>
        <node concept="3cpWsn" id="1nk9htSGUDg" role="1Duv9x">
          <property role="TrG5h" value="cycle" />
          <node concept="3uibUv" id="1nk9htSGUDh" role="1tU5fm">
            <ref role="3uigEE" to="33ny:~Map$Entry" resolve="Map.Entry" />
            <node concept="3uibUv" id="1nk9htSGUDi" role="11_B2D">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="3uibUv" id="1nk9htSGUDj" role="11_B2D">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
          </node>
        </node>
        <node concept="3clFbS" id="1nk9htSGUDk" role="2LFqv$">
          <node concept="3cpWs8" id="1nk9htSGUDl" role="3cqZAp">
            <node concept="3cpWsn" id="1nk9htSGUDm" role="3cpWs9">
              <property role="TrG5h" value="message" />
              <node concept="3uibUv" id="1nk9htSGUDn" role="1tU5fm">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
              <node concept="2OqwBi" id="1nk9htSGUDo" role="33vP2m">
                <node concept="37vLTw" id="1nk9htSGUDp" role="2Oq$k0">
                  <ref role="3cqZAo" node="1nk9htSGUDg" resolve="cycle" />
                </node>
                <node concept="liA8E" id="1nk9htSGUDq" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Map$Entry.getValue()" resolve="getValue" />
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbJ" id="1nk9htSGUDr" role="3cqZAp">
            <node concept="3y3z36" id="1nk9htSGUDs" role="3clFbw">
              <node concept="37vLTw" id="1nk9htSGUDt" role="3uHU7B">
                <ref role="3cqZAo" node="1nk9htSGUDm" resolve="message" />
              </node>
              <node concept="10Nm6u" id="1nk9htSGUDu" role="3uHU7w" />
            </node>
            <node concept="3clFbS" id="1nk9htSGUDv" role="3clFbx">
              <node concept="a7r0C" id="1nk9htSGUDD" role="3cqZAp">
                <node concept="37vLTw" id="1nk9htSGUDE" role="a7wSD">
                  <ref role="3cqZAo" node="1nk9htSGUDm" resolve="message" />
                </node>
                <node concept="2OqwBi" id="1nk9htSGUDF" role="1urrMF">
                  <node concept="37vLTw" id="1nk9htSGUDG" role="2Oq$k0">
                    <ref role="3cqZAo" node="1nk9htSGUDg" resolve="cycle" />
                  </node>
                  <node concept="liA8E" id="1nk9htSGUDH" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Map$Entry.getKey()" resolve="getKey" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

