<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:7e594488-a64d-43e3-bd49-6c5aa0e302e3(arqn.core.intentions)">
  <persistence version="9" />
  <languages>
    <use id="d7a92d38-f7db-40d0-8431-763b0c3c9f20" name="jetbrains.mps.lang.intentions" version="1" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <devkit ref="fbc25dd2-5da4-483a-8b19-70928e1b62d7(jetbrains.mps.devkit.general-purpose)" />
  </languages>
  <imports>
    <import index="2k9e" ref="6ed54515-acc8-4d1e-a16c-9fd6cfe951ea/java:jetbrains.mps.smodel.adapter.structure(MPS.Core/)" />
    <import index="mhbf" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.model(MPS.OpenAPI/)" />
    <import index="c17a" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.language(MPS.OpenAPI/)" />
    <import index="rih5" ref="r:51fbdd66-3e6e-4b27-b9df-8cf503f095fd(arqn.core.structure)" />
    <import index="w1kc" ref="6ed54515-acc8-4d1e-a16c-9fd6cfe951ea/java:jetbrains.mps.smodel(MPS.Core/)" />
    <import index="33ny" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util(JDK/)" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
    <import index="82uw" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util.function(JDK/)" />
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1080223426719" name="jetbrains.mps.baseLanguage.structure.OrExpression" flags="nn" index="22lmx$" />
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
      <concept id="1070534370425" name="jetbrains.mps.baseLanguage.structure.IntegerType" flags="in" index="10Oyi0" />
      <concept id="1070534934090" name="jetbrains.mps.baseLanguage.structure.CastExpression" flags="nn" index="10QFUN">
        <child id="1070534934091" name="type" index="10QFUM" />
        <child id="1070534934092" name="expression" index="10QFUP" />
      </concept>
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1513279640923991009" name="jetbrains.mps.baseLanguage.structure.IGenericClassCreator" flags="ngI" index="366HgL">
        <property id="1513279640906337053" name="inferTypeParams" index="373rjd" />
      </concept>
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="4269842503726207156" name="jetbrains.mps.baseLanguage.structure.LongLiteral" flags="nn" index="1adDum">
        <property id="4269842503726207157" name="value" index="1adDun" />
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
      <concept id="1068580123137" name="jetbrains.mps.baseLanguage.structure.BooleanConstant" flags="nn" index="3clFbT" />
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
      <concept id="1212685548494" name="jetbrains.mps.baseLanguage.structure.ClassCreator" flags="nn" index="1pGfFk">
        <child id="1212687122400" name="typeParameter" index="1pMfVU" />
      </concept>
      <concept id="1107535904670" name="jetbrains.mps.baseLanguage.structure.ClassifierType" flags="in" index="3uibUv">
        <reference id="1107535924139" name="classifier" index="3uigEE" />
        <child id="1109201940907" name="parameter" index="11_B2D" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
      <concept id="1214918800624" name="jetbrains.mps.baseLanguage.structure.PostfixIncrementExpression" flags="nn" index="3uNrnE" />
      <concept id="1073239437375" name="jetbrains.mps.baseLanguage.structure.NotEqualsExpression" flags="nn" index="3y3z36" />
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
      <concept id="1080120340718" name="jetbrains.mps.baseLanguage.structure.AndExpression" flags="nn" index="1Wc70l" />
      <concept id="8064396509828172209" name="jetbrains.mps.baseLanguage.structure.UnaryMinus" flags="nn" index="1ZRNhn" />
    </language>
    <language id="d7a92d38-f7db-40d0-8431-763b0c3c9f20" name="jetbrains.mps.lang.intentions">
      <concept id="1192794744107" name="jetbrains.mps.lang.intentions.structure.IntentionDeclaration" flags="ig" index="2S6QgY" />
      <concept id="1192794782375" name="jetbrains.mps.lang.intentions.structure.DescriptionBlock" flags="in" index="2S6ZIM" />
      <concept id="1192795771125" name="jetbrains.mps.lang.intentions.structure.IsApplicableBlock" flags="in" index="2SaL7w" />
      <concept id="1192795911897" name="jetbrains.mps.lang.intentions.structure.ExecuteBlock" flags="in" index="2Sbjvc" />
      <concept id="1192796902958" name="jetbrains.mps.lang.intentions.structure.ConceptFunctionParameter_node" flags="nn" index="2Sf5sV" />
      <concept id="2522969319638091381" name="jetbrains.mps.lang.intentions.structure.BaseIntentionDeclaration" flags="ig" index="2ZfUlf">
        <property id="2522969319638091386" name="isAvailableInChildNodes" index="2ZfUl0" />
        <reference id="2522969319638198290" name="forConcept" index="2ZfgGC" />
        <child id="2522969319638198291" name="executeFunction" index="2ZfgGD" />
        <child id="2522969319638093995" name="isApplicableFunction" index="2ZfVeh" />
        <child id="2522969319638093993" name="descriptionFunction" index="2ZfVej" />
      </concept>
    </language>
    <language id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel">
      <concept id="1145404486709" name="jetbrains.mps.lang.smodel.structure.SemanticDowncastExpression" flags="nn" index="2JrnkZ">
        <child id="1145404616321" name="leftExpression" index="2JrQYb" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="2S6QgY" id="4i9vCyoF5K2">
    <property role="TrG5h" value="WrapMitigationInOperation" />
    <property role="2ZfUl0" value="true" />
    <ref role="2ZfgGC" to="rih5:5lPV9Aggsdo" resolve="MitigationNode" />
    <node concept="2S6ZIM" id="4i9vCyoF5K3" role="2ZfVej">
      <node concept="3clFbS" id="4i9vCyoF5K4" role="2VODD2">
        <node concept="3cpWs6" id="4i9vCyoF5Kf" role="3cqZAp">
          <node concept="Xl_RD" id="4i9vCyoF5Kg" role="3cqZAk">
            <property role="Xl_RC" value="Wrap in and / or" />
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="4i9vCyoF5K5" role="2ZfgGD">
      <node concept="3clFbS" id="4i9vCyoF5K6" role="2VODD2">
        <node concept="3cpWs8" id="4i9vCyoFbrG" role="3cqZAp">
          <node concept="3cpWsn" id="4i9vCyoFbrF" role="3cpWs9">
            <property role="TrG5h" value="parent" />
            <node concept="3uibUv" id="4i9vCyoFbrH" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="2OqwBi" id="4i9vCyoFbXC" role="33vP2m">
              <node concept="2JrnkZ" id="4i9vCyoFbt0" role="2Oq$k0">
                <node concept="2Sf5sV" id="4i9vCyoFbsz" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="4i9vCyoFbXD" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4i9vCyoFbrK" role="3cqZAp">
          <node concept="3cpWsn" id="4i9vCyoFbrJ" role="3cpWs9">
            <property role="TrG5h" value="role" />
            <node concept="3uibUv" id="4i9vCyoFbrL" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SContainmentLink" resolve="SContainmentLink" />
            </node>
            <node concept="2OqwBi" id="4i9vCyoFbXQ" role="33vP2m">
              <node concept="2JrnkZ" id="4i9vCyoFbtl" role="2Oq$k0">
                <node concept="2Sf5sV" id="4i9vCyoFbs_" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="4i9vCyoFbXR" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getContainmentLink()" resolve="getContainmentLink" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4i9vCyoFbrN" role="3cqZAp">
          <node concept="22lmx$" id="4i9vCyoFbrO" role="3clFbw">
            <node concept="3clFbC" id="4i9vCyoFbrP" role="3uHU7B">
              <node concept="37vLTw" id="4i9vCyoFbrQ" role="3uHU7B">
                <ref role="3cqZAo" node="4i9vCyoFbrF" resolve="parent" />
              </node>
              <node concept="10Nm6u" id="4i9vCyoFbrR" role="3uHU7w" />
            </node>
            <node concept="3clFbC" id="4i9vCyoFbrS" role="3uHU7w">
              <node concept="37vLTw" id="4i9vCyoFbrT" role="3uHU7B">
                <ref role="3cqZAo" node="4i9vCyoFbrJ" resolve="role" />
              </node>
              <node concept="10Nm6u" id="4i9vCyoFbrU" role="3uHU7w" />
            </node>
          </node>
          <node concept="3clFbS" id="4i9vCyoFbrW" role="3clFbx">
            <node concept="3cpWs6" id="4i9vCyoFbrX" role="3cqZAp" />
          </node>
        </node>
        <node concept="3cpWs8" id="4i9vCyoFbrZ" role="3cqZAp">
          <node concept="3cpWsn" id="4i9vCyoFbrY" role="3cpWs9">
            <property role="TrG5h" value="wrapper" />
            <node concept="3uibUv" id="4i9vCyoFbs0" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="2OqwBi" id="4i9vCyoFcin" role="33vP2m">
              <node concept="2OqwBi" id="4i9vCyoFbY4" role="2Oq$k0">
                <node concept="2JrnkZ" id="4i9vCyoFbtM" role="2Oq$k0">
                  <node concept="2Sf5sV" id="4i9vCyoFbsB" role="2JrQYb" />
                </node>
                <node concept="liA8E" id="4i9vCyoFbY5" role="2OqNvi">
                  <ref role="37wK5l" to="mhbf:~SNode.getModel()" resolve="getModel" />
                </node>
              </node>
              <node concept="liA8E" id="4i9vCyoFcio" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SModel.createNode(org.jetbrains.mps.openapi.language.SConcept)" resolve="createNode" />
                <node concept="2YIFZM" id="4i9vCyoFciT" role="37wK5m">
                  <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
                  <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getConcept(long,long,long,java.lang.String)" resolve="getConcept" />
                  <node concept="1adDum" id="4i9vCyoFciU" role="37wK5m">
                    <property role="1adDun" value="-7510566157944403241L" />
                  </node>
                  <node concept="1adDum" id="4i9vCyoFciV" role="37wK5m">
                    <property role="1adDun" value="-5459137960054968729L" />
                  </node>
                  <node concept="1adDum" id="4i9vCyoFciW" role="37wK5m">
                    <property role="1adDun" value="6158088209793401689L" />
                  </node>
                  <node concept="Xl_RD" id="4i9vCyoFciX" role="37wK5m">
                    <property role="Xl_RC" value="arqn.core.structure.MitigationPropagation" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4i9vCyoFbs8" role="3cqZAp">
          <node concept="2OqwBi" id="4i9vCyoFcj8" role="3clFbG">
            <node concept="37vLTw" id="4i9vCyoFciu" role="2Oq$k0">
              <ref role="3cqZAo" node="4i9vCyoFbrF" resolve="parent" />
            </node>
            <node concept="liA8E" id="4i9vCyoFcj9" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.insertChildBefore(org.jetbrains.mps.openapi.language.SContainmentLink,org.jetbrains.mps.openapi.model.SNode,org.jetbrains.mps.openapi.model.SNode)" resolve="insertChildBefore" />
              <node concept="37vLTw" id="4i9vCyoFcja" role="37wK5m">
                <ref role="3cqZAo" node="4i9vCyoFbrJ" resolve="role" />
              </node>
              <node concept="37vLTw" id="4i9vCyoFcjb" role="37wK5m">
                <ref role="3cqZAo" node="4i9vCyoFbrY" resolve="wrapper" />
              </node>
              <node concept="2Sf5sV" id="4i9vCyoFcjc" role="37wK5m" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4i9vCyoFbsd" role="3cqZAp">
          <node concept="2OqwBi" id="4i9vCyoFcjn" role="3clFbG">
            <node concept="37vLTw" id="4i9vCyoFciz" role="2Oq$k0">
              <ref role="3cqZAo" node="4i9vCyoFbrF" resolve="parent" />
            </node>
            <node concept="liA8E" id="4i9vCyoFcjo" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.removeChild(org.jetbrains.mps.openapi.model.SNode)" resolve="removeChild" />
              <node concept="2Sf5sV" id="4i9vCyoFcjp" role="37wK5m" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4i9vCyoFbsg" role="3cqZAp">
          <node concept="2OqwBi" id="4i9vCyoFcj$" role="3clFbG">
            <node concept="37vLTw" id="4i9vCyoFciA" role="2Oq$k0">
              <ref role="3cqZAo" node="4i9vCyoFbrY" resolve="wrapper" />
            </node>
            <node concept="liA8E" id="4i9vCyoFcj_" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.addChild(org.jetbrains.mps.openapi.language.SContainmentLink,org.jetbrains.mps.openapi.model.SNode)" resolve="addChild" />
              <node concept="2YIFZM" id="4i9vCyoFck1" role="37wK5m">
                <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
                <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getContainmentLink(long,long,long,long,java.lang.String)" resolve="getContainmentLink" />
                <node concept="1adDum" id="4i9vCyoFck2" role="37wK5m">
                  <property role="1adDun" value="-7510566157944403241L" />
                </node>
                <node concept="1adDum" id="4i9vCyoFck3" role="37wK5m">
                  <property role="1adDun" value="-5459137960054968729L" />
                </node>
                <node concept="1adDum" id="4i9vCyoFck4" role="37wK5m">
                  <property role="1adDun" value="6158088209793401689L" />
                </node>
                <node concept="1adDum" id="4i9vCyoFck5" role="37wK5m">
                  <property role="1adDun" value="6158088209793401690L" />
                </node>
                <node concept="Xl_RD" id="4i9vCyoFck6" role="37wK5m">
                  <property role="Xl_RC" value="nodes" />
                </node>
              </node>
              <node concept="2Sf5sV" id="4i9vCyoFcjG" role="37wK5m" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4i9vCyoHsvD" role="3cqZAp">
          <node concept="3cpWsn" id="4i9vCyoHsvC" role="3cpWs9">
            <property role="TrG5h" value="operation" />
            <node concept="3uibUv" id="4i9vCyoHsvE" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SReferenceLink" resolve="SReferenceLink" />
            </node>
            <node concept="2YIFZM" id="4i9vCyoHsvT" role="33vP2m">
              <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
              <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getReferenceLink(long,long,long,long,java.lang.String)" resolve="getReferenceLink" />
              <node concept="1adDum" id="4i9vCyoHsvU" role="37wK5m">
                <property role="1adDun" value="-7510566157944403241L" />
              </node>
              <node concept="1adDum" id="4i9vCyoHsvV" role="37wK5m">
                <property role="1adDun" value="-5459137960054968729L" />
              </node>
              <node concept="1adDum" id="4i9vCyoHsvW" role="37wK5m">
                <property role="1adDun" value="6158088209793401689L" />
              </node>
              <node concept="1adDum" id="4i9vCyoHsvX" role="37wK5m">
                <property role="1adDun" value="6158088209793401691L" />
              </node>
              <node concept="Xl_RD" id="4i9vCyoHsvY" role="37wK5m">
                <property role="Xl_RC" value="operation" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4i9vCyoHsvL" role="3cqZAp">
          <node concept="2OqwBi" id="4i9vCyoHswh" role="3clFbG">
            <node concept="37vLTw" id="4i9vCyoHsvZ" role="2Oq$k0">
              <ref role="3cqZAo" node="4i9vCyoFbrY" resolve="wrapper" />
            </node>
            <node concept="liA8E" id="4i9vCyoHswi" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.setReference(org.jetbrains.mps.openapi.language.SReferenceLink,org.jetbrains.mps.openapi.model.SReference)" resolve="setReference" />
              <node concept="37vLTw" id="4i9vCyoHswj" role="37wK5m">
                <ref role="3cqZAo" node="4i9vCyoHsvC" resolve="operation" />
              </node>
              <node concept="2YIFZM" id="4i9vCyoHsVl" role="37wK5m">
                <ref role="1Pybhc" to="w1kc:~DynamicReference" resolve="DynamicReference" />
                <ref role="37wK5l" to="w1kc:~DynamicReference.createDynamicReference(org.jetbrains.mps.openapi.language.SReferenceLink,org.jetbrains.mps.openapi.model.SNode,java.lang.String,java.lang.String)" resolve="createDynamicReference" />
                <node concept="37vLTw" id="4i9vCyoHsVm" role="37wK5m">
                  <ref role="3cqZAo" node="4i9vCyoHsvC" resolve="operation" />
                </node>
                <node concept="37vLTw" id="4i9vCyoHsVn" role="37wK5m">
                  <ref role="3cqZAo" node="4i9vCyoFbrY" resolve="wrapper" />
                </node>
                <node concept="10Nm6u" id="4i9vCyoHsVo" role="37wK5m" />
                <node concept="Xl_RD" id="4i9vCyoHsVp" role="37wK5m">
                  <property role="Xl_RC" value="and" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="2S6QgY" id="4i9vCyoF5K7">
    <property role="TrG5h" value="WrapAttackTreeInOperation" />
    <property role="2ZfUl0" value="true" />
    <ref role="2ZfgGC" to="rih5:4P1t5ufdljS" resolve="AttackTreeNode" />
    <node concept="2S6ZIM" id="4i9vCyoF5K8" role="2ZfVej">
      <node concept="3clFbS" id="4i9vCyoF5K9" role="2VODD2">
        <node concept="3cpWs6" id="4i9vCyoFcQS" role="3cqZAp">
          <node concept="Xl_RD" id="4i9vCyoFcQT" role="3cqZAk">
            <property role="Xl_RC" value="Wrap in and / or" />
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="4i9vCyoF5Ka" role="2ZfgGD">
      <node concept="3clFbS" id="4i9vCyoF5Kb" role="2VODD2">
        <node concept="3cpWs8" id="4i9vCyoFd3S" role="3cqZAp">
          <node concept="3cpWsn" id="4i9vCyoFd3R" role="3cpWs9">
            <property role="TrG5h" value="parent" />
            <node concept="3uibUv" id="4i9vCyoFd3T" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="2OqwBi" id="4i9vCyoFd61" role="33vP2m">
              <node concept="2JrnkZ" id="4i9vCyoFd52" role="2Oq$k0">
                <node concept="2Sf5sV" id="4i9vCyoFd4_" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="4i9vCyoFd62" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4i9vCyoFd3W" role="3cqZAp">
          <node concept="3cpWsn" id="4i9vCyoFd3V" role="3cpWs9">
            <property role="TrG5h" value="role" />
            <node concept="3uibUv" id="4i9vCyoFd3X" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SContainmentLink" resolve="SContainmentLink" />
            </node>
            <node concept="2OqwBi" id="4i9vCyoFd6f" role="33vP2m">
              <node concept="2JrnkZ" id="4i9vCyoFd5n" role="2Oq$k0">
                <node concept="2Sf5sV" id="4i9vCyoFd4B" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="4i9vCyoFd6g" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getContainmentLink()" resolve="getContainmentLink" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4i9vCyoFd3Z" role="3cqZAp">
          <node concept="22lmx$" id="4i9vCyoFd40" role="3clFbw">
            <node concept="3clFbC" id="4i9vCyoFd41" role="3uHU7B">
              <node concept="37vLTw" id="4i9vCyoFd42" role="3uHU7B">
                <ref role="3cqZAo" node="4i9vCyoFd3R" resolve="parent" />
              </node>
              <node concept="10Nm6u" id="4i9vCyoFd43" role="3uHU7w" />
            </node>
            <node concept="3clFbC" id="4i9vCyoFd44" role="3uHU7w">
              <node concept="37vLTw" id="4i9vCyoFd45" role="3uHU7B">
                <ref role="3cqZAo" node="4i9vCyoFd3V" resolve="role" />
              </node>
              <node concept="10Nm6u" id="4i9vCyoFd46" role="3uHU7w" />
            </node>
          </node>
          <node concept="3clFbS" id="4i9vCyoFd48" role="3clFbx">
            <node concept="3cpWs6" id="4i9vCyoFd49" role="3cqZAp" />
          </node>
        </node>
        <node concept="3cpWs8" id="4i9vCyoFd4b" role="3cqZAp">
          <node concept="3cpWsn" id="4i9vCyoFd4a" role="3cpWs9">
            <property role="TrG5h" value="wrapper" />
            <node concept="3uibUv" id="4i9vCyoFd4c" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="2OqwBi" id="4i9vCyoFd7l" role="33vP2m">
              <node concept="2OqwBi" id="4i9vCyoFd6t" role="2Oq$k0">
                <node concept="2JrnkZ" id="4i9vCyoFd5O" role="2Oq$k0">
                  <node concept="2Sf5sV" id="4i9vCyoFd4D" role="2JrQYb" />
                </node>
                <node concept="liA8E" id="4i9vCyoFd6u" role="2OqNvi">
                  <ref role="37wK5l" to="mhbf:~SNode.getModel()" resolve="getModel" />
                </node>
              </node>
              <node concept="liA8E" id="4i9vCyoFd7m" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SModel.createNode(org.jetbrains.mps.openapi.language.SConcept)" resolve="createNode" />
                <node concept="2YIFZM" id="4i9vCyoFd7H" role="37wK5m">
                  <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
                  <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getConcept(long,long,long,java.lang.String)" resolve="getConcept" />
                  <node concept="1adDum" id="4i9vCyoFd7I" role="37wK5m">
                    <property role="1adDun" value="-7510566157944403241L" />
                  </node>
                  <node concept="1adDum" id="4i9vCyoFd7J" role="37wK5m">
                    <property role="1adDun" value="-5459137960054968729L" />
                  </node>
                  <node concept="1adDum" id="4i9vCyoFd7K" role="37wK5m">
                    <property role="1adDun" value="5566858533820257530L" />
                  </node>
                  <node concept="Xl_RD" id="4i9vCyoFd7L" role="37wK5m">
                    <property role="Xl_RC" value="arqn.core.structure.Propagation" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4i9vCyoFd4k" role="3cqZAp">
          <node concept="2OqwBi" id="4i9vCyoFd7W" role="3clFbG">
            <node concept="37vLTw" id="4i9vCyoFd7s" role="2Oq$k0">
              <ref role="3cqZAo" node="4i9vCyoFd3R" resolve="parent" />
            </node>
            <node concept="liA8E" id="4i9vCyoFd7X" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.insertChildBefore(org.jetbrains.mps.openapi.language.SContainmentLink,org.jetbrains.mps.openapi.model.SNode,org.jetbrains.mps.openapi.model.SNode)" resolve="insertChildBefore" />
              <node concept="37vLTw" id="4i9vCyoFd7Y" role="37wK5m">
                <ref role="3cqZAo" node="4i9vCyoFd3V" resolve="role" />
              </node>
              <node concept="37vLTw" id="4i9vCyoFd7Z" role="37wK5m">
                <ref role="3cqZAo" node="4i9vCyoFd4a" resolve="wrapper" />
              </node>
              <node concept="2Sf5sV" id="4i9vCyoFd80" role="37wK5m" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4i9vCyoFd4p" role="3cqZAp">
          <node concept="2OqwBi" id="4i9vCyoFd8b" role="3clFbG">
            <node concept="37vLTw" id="4i9vCyoFd7x" role="2Oq$k0">
              <ref role="3cqZAo" node="4i9vCyoFd3R" resolve="parent" />
            </node>
            <node concept="liA8E" id="4i9vCyoFd8c" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.removeChild(org.jetbrains.mps.openapi.model.SNode)" resolve="removeChild" />
              <node concept="2Sf5sV" id="4i9vCyoFd8d" role="37wK5m" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4i9vCyoFd4s" role="3cqZAp">
          <node concept="2OqwBi" id="4i9vCyoFd8o" role="3clFbG">
            <node concept="37vLTw" id="4i9vCyoFd7$" role="2Oq$k0">
              <ref role="3cqZAo" node="4i9vCyoFd4a" resolve="wrapper" />
            </node>
            <node concept="liA8E" id="4i9vCyoFd8p" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.addChild(org.jetbrains.mps.openapi.language.SContainmentLink,org.jetbrains.mps.openapi.model.SNode)" resolve="addChild" />
              <node concept="2YIFZM" id="4i9vCyoFd8x" role="37wK5m">
                <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
                <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getContainmentLink(long,long,long,long,java.lang.String)" resolve="getContainmentLink" />
                <node concept="1adDum" id="4i9vCyoFd8y" role="37wK5m">
                  <property role="1adDun" value="-7510566157944403241L" />
                </node>
                <node concept="1adDum" id="4i9vCyoFd8z" role="37wK5m">
                  <property role="1adDun" value="-5459137960054968729L" />
                </node>
                <node concept="1adDum" id="4i9vCyoFd8$" role="37wK5m">
                  <property role="1adDun" value="5566858533820257530L" />
                </node>
                <node concept="1adDum" id="4i9vCyoFd8_" role="37wK5m">
                  <property role="1adDun" value="5566858533820257605L" />
                </node>
                <node concept="Xl_RD" id="4i9vCyoFd8A" role="37wK5m">
                  <property role="Xl_RC" value="nodes" />
                </node>
              </node>
              <node concept="2Sf5sV" id="4i9vCyoFd8w" role="37wK5m" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4i9vCyoHt$E" role="3cqZAp">
          <node concept="3cpWsn" id="4i9vCyoHt$D" role="3cpWs9">
            <property role="TrG5h" value="operation" />
            <node concept="3uibUv" id="4i9vCyoHt$F" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SReferenceLink" resolve="SReferenceLink" />
            </node>
            <node concept="2YIFZM" id="4i9vCyoHt$U" role="33vP2m">
              <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
              <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getReferenceLink(long,long,long,long,java.lang.String)" resolve="getReferenceLink" />
              <node concept="1adDum" id="4i9vCyoHt$V" role="37wK5m">
                <property role="1adDun" value="-7510566157944403241L" />
              </node>
              <node concept="1adDum" id="4i9vCyoHt$W" role="37wK5m">
                <property role="1adDun" value="-5459137960054968729L" />
              </node>
              <node concept="1adDum" id="4i9vCyoHt$X" role="37wK5m">
                <property role="1adDun" value="5566858533820257530L" />
              </node>
              <node concept="1adDum" id="4i9vCyoHt$Y" role="37wK5m">
                <property role="1adDun" value="5566858533820257606L" />
              </node>
              <node concept="Xl_RD" id="4i9vCyoHt$Z" role="37wK5m">
                <property role="Xl_RC" value="operation" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4i9vCyoHt$M" role="3cqZAp">
          <node concept="2OqwBi" id="4i9vCyoHt_i" role="3clFbG">
            <node concept="37vLTw" id="4i9vCyoHt_0" role="2Oq$k0">
              <ref role="3cqZAo" node="4i9vCyoFd4a" resolve="wrapper" />
            </node>
            <node concept="liA8E" id="4i9vCyoHt_j" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.setReference(org.jetbrains.mps.openapi.language.SReferenceLink,org.jetbrains.mps.openapi.model.SReference)" resolve="setReference" />
              <node concept="37vLTw" id="4i9vCyoHt_k" role="37wK5m">
                <ref role="3cqZAo" node="4i9vCyoHt$D" resolve="operation" />
              </node>
              <node concept="2YIFZM" id="4i9vCyoHt_q" role="37wK5m">
                <ref role="1Pybhc" to="w1kc:~DynamicReference" resolve="DynamicReference" />
                <ref role="37wK5l" to="w1kc:~DynamicReference.createDynamicReference(org.jetbrains.mps.openapi.language.SReferenceLink,org.jetbrains.mps.openapi.model.SNode,java.lang.String,java.lang.String)" resolve="createDynamicReference" />
                <node concept="37vLTw" id="4i9vCyoHt_r" role="37wK5m">
                  <ref role="3cqZAo" node="4i9vCyoHt$D" resolve="operation" />
                </node>
                <node concept="37vLTw" id="4i9vCyoHt_s" role="37wK5m">
                  <ref role="3cqZAo" node="4i9vCyoFd4a" resolve="wrapper" />
                </node>
                <node concept="10Nm6u" id="4i9vCyoHt_t" role="37wK5m" />
                <node concept="Xl_RD" id="4i9vCyoHt_u" role="37wK5m">
                  <property role="Xl_RC" value="and" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="2S6QgY" id="1GWnhd9Urqi">
    <property role="TrG5h" value="UnwrapAttackTreeOperation" />
    <property role="2ZfUl0" value="true" />
    <ref role="2ZfgGC" to="rih5:4P1t5ufdljU" resolve="Propagation" />
    <node concept="2S6ZIM" id="1GWnhd9Urqj" role="2ZfVej">
      <node concept="3clFbS" id="1GWnhd9Uyqo" role="2VODD2">
        <node concept="3cpWs6" id="1GWnhd9Uyqm" role="3cqZAp">
          <node concept="Xl_RD" id="1GWnhd9Uyqn" role="3cqZAk">
            <property role="Xl_RC" value="Remove and / or, keep its children" />
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="1GWnhd9Urqn" role="2ZfgGD">
      <node concept="3clFbS" id="1GWnhd9UzDx" role="2VODD2">
        <node concept="3cpWs8" id="1GWnhd9UzCx" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9UzCw" role="3cpWs9">
            <property role="TrG5h" value="parent" />
            <node concept="3uibUv" id="1GWnhd9UzCy" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="2OqwBi" id="1GWnhd9UzFO" role="33vP2m">
              <node concept="2JrnkZ" id="1GWnhd9UzEa" role="2Oq$k0">
                <node concept="2Sf5sV" id="1GWnhd9UzDy" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="1GWnhd9UzFP" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="1GWnhd9UzC_" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9UzC$" role="3cpWs9">
            <property role="TrG5h" value="role" />
            <node concept="3uibUv" id="1GWnhd9UzCA" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SContainmentLink" resolve="SContainmentLink" />
            </node>
            <node concept="2OqwBi" id="1GWnhd9UzG2" role="33vP2m">
              <node concept="2JrnkZ" id="1GWnhd9UzED" role="2Oq$k0">
                <node concept="2Sf5sV" id="1GWnhd9UzD$" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="1GWnhd9UzG3" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getContainmentLink()" resolve="getContainmentLink" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="1GWnhd9UzCC" role="3cqZAp">
          <node concept="22lmx$" id="1GWnhd9UzCD" role="3clFbw">
            <node concept="3clFbC" id="1GWnhd9UzCE" role="3uHU7B">
              <node concept="37vLTw" id="1GWnhd9UzCF" role="3uHU7B">
                <ref role="3cqZAo" node="1GWnhd9UzCw" resolve="parent" />
              </node>
              <node concept="10Nm6u" id="1GWnhd9UzCG" role="3uHU7w" />
            </node>
            <node concept="3clFbC" id="1GWnhd9UzCH" role="3uHU7w">
              <node concept="37vLTw" id="1GWnhd9UzCI" role="3uHU7B">
                <ref role="3cqZAo" node="1GWnhd9UzC$" resolve="role" />
              </node>
              <node concept="10Nm6u" id="1GWnhd9UzCJ" role="3uHU7w" />
            </node>
          </node>
          <node concept="3clFbS" id="1GWnhd9UzCL" role="3clFbx">
            <node concept="3cpWs6" id="1GWnhd9UzCM" role="3cqZAp" />
          </node>
        </node>
        <node concept="3cpWs8" id="1GWnhd9UzCO" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9UzCN" role="3cpWs9">
            <property role="TrG5h" value="nodes" />
            <node concept="3uibUv" id="1GWnhd9UzCP" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SContainmentLink" resolve="SContainmentLink" />
            </node>
            <node concept="2YIFZM" id="1GWnhd9UDF3" role="33vP2m">
              <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
              <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getContainmentLink(long,long,long,long,java.lang.String)" resolve="getContainmentLink" />
              <node concept="1ZRNhn" id="1GWnhd9UDF4" role="37wK5m">
                <node concept="1adDum" id="1GWnhd9UDF5" role="2$L3a6">
                  <property role="1adDun" value="7510566157944403241L" />
                </node>
              </node>
              <node concept="1ZRNhn" id="1GWnhd9UDF6" role="37wK5m">
                <node concept="1adDum" id="1GWnhd9UDF7" role="2$L3a6">
                  <property role="1adDun" value="5459137960054968729L" />
                </node>
              </node>
              <node concept="1adDum" id="1GWnhd9UDF8" role="37wK5m">
                <property role="1adDun" value="5566858533820257530L" />
              </node>
              <node concept="1adDum" id="1GWnhd9UDF9" role="37wK5m">
                <property role="1adDun" value="5566858533820257605L" />
              </node>
              <node concept="Xl_RD" id="1GWnhd9UDFa" role="37wK5m">
                <property role="Xl_RC" value="nodes" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="1GWnhd9UzCZ" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9UzCY" role="3cpWs9">
            <property role="TrG5h" value="children" />
            <node concept="3uibUv" id="1GWnhd9UzD0" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="3uibUv" id="1GWnhd9UzD1" role="11_B2D">
                <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
              </node>
            </node>
            <node concept="2ShNRf" id="1GWnhd9UDFb" role="33vP2m">
              <node concept="1pGfFk" id="1GWnhd9UDFg" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~ArrayList.&lt;init&gt;()" resolve="ArrayList" />
                <node concept="3uibUv" id="1GWnhd9UDFh" role="1pMfVU">
                  <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="1GWnhd9UzD4" role="3cqZAp">
          <node concept="2OqwBi" id="1GWnhd9UzGg" role="1DdaDG">
            <node concept="2JrnkZ" id="1GWnhd9UzF8" role="2Oq$k0">
              <node concept="2Sf5sV" id="1GWnhd9UzDA" role="2JrQYb" />
            </node>
            <node concept="liA8E" id="1GWnhd9UzGh" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.getChildren(org.jetbrains.mps.openapi.language.SContainmentLink)" resolve="getChildren" />
              <node concept="37vLTw" id="1GWnhd9UzGi" role="37wK5m">
                <ref role="3cqZAo" node="1GWnhd9UzCN" resolve="nodes" />
              </node>
            </node>
          </node>
          <node concept="3cpWsn" id="1GWnhd9UzDa" role="1Duv9x">
            <property role="TrG5h" value="child" />
            <node concept="3uibUv" id="1GWnhd9UzDc" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
          </node>
          <node concept="3clFbS" id="1GWnhd9UzD6" role="2LFqv$">
            <node concept="3clFbF" id="1GWnhd9UzD7" role="3cqZAp">
              <node concept="2OqwBi" id="1GWnhd9UDHJ" role="3clFbG">
                <node concept="37vLTw" id="1GWnhd9UDFi" role="2Oq$k0">
                  <ref role="3cqZAo" node="1GWnhd9UzCY" resolve="children" />
                </node>
                <node concept="liA8E" id="1GWnhd9UDHK" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~List.add(java.lang.Object)" resolve="add" />
                  <node concept="37vLTw" id="1GWnhd9UDHL" role="37wK5m">
                    <ref role="3cqZAo" node="1GWnhd9UzDa" resolve="child" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="1GWnhd9UzDf" role="3cqZAp">
          <node concept="37vLTw" id="1GWnhd9UzDt" role="1DdaDG">
            <ref role="3cqZAo" node="1GWnhd9UzCY" resolve="children" />
          </node>
          <node concept="3cpWsn" id="1GWnhd9UzDq" role="1Duv9x">
            <property role="TrG5h" value="child" />
            <node concept="3uibUv" id="1GWnhd9UzDs" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
          </node>
          <node concept="3clFbS" id="1GWnhd9UzDh" role="2LFqv$">
            <node concept="3clFbF" id="1GWnhd9UzDi" role="3cqZAp">
              <node concept="2OqwBi" id="1GWnhd9UzGv" role="3clFbG">
                <node concept="2JrnkZ" id="1GWnhd9UzFB" role="2Oq$k0">
                  <node concept="2Sf5sV" id="1GWnhd9UzDC" role="2JrQYb" />
                </node>
                <node concept="liA8E" id="1GWnhd9UzGw" role="2OqNvi">
                  <ref role="37wK5l" to="mhbf:~SNode.removeChild(org.jetbrains.mps.openapi.model.SNode)" resolve="removeChild" />
                  <node concept="37vLTw" id="1GWnhd9UzGx" role="37wK5m">
                    <ref role="3cqZAo" node="1GWnhd9UzDq" resolve="child" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="1GWnhd9UzDl" role="3cqZAp">
              <node concept="2OqwBi" id="1GWnhd9UDHW" role="3clFbG">
                <node concept="37vLTw" id="1GWnhd9UDFl" role="2Oq$k0">
                  <ref role="3cqZAo" node="1GWnhd9UzCw" resolve="parent" />
                </node>
                <node concept="liA8E" id="1GWnhd9UDHX" role="2OqNvi">
                  <ref role="37wK5l" to="mhbf:~SNode.insertChildBefore(org.jetbrains.mps.openapi.language.SContainmentLink,org.jetbrains.mps.openapi.model.SNode,org.jetbrains.mps.openapi.model.SNode)" resolve="insertChildBefore" />
                  <node concept="37vLTw" id="1GWnhd9UDHY" role="37wK5m">
                    <ref role="3cqZAo" node="1GWnhd9UzC$" resolve="role" />
                  </node>
                  <node concept="37vLTw" id="1GWnhd9UDHZ" role="37wK5m">
                    <ref role="3cqZAo" node="1GWnhd9UzDq" resolve="child" />
                  </node>
                  <node concept="2Sf5sV" id="1GWnhd9UDI0" role="37wK5m" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="1GWnhd9UzDu" role="3cqZAp">
          <node concept="2OqwBi" id="1GWnhd9UDIb" role="3clFbG">
            <node concept="37vLTw" id="1GWnhd9UDFq" role="2Oq$k0">
              <ref role="3cqZAo" node="1GWnhd9UzCw" resolve="parent" />
            </node>
            <node concept="liA8E" id="1GWnhd9UDIc" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.removeChild(org.jetbrains.mps.openapi.model.SNode)" resolve="removeChild" />
              <node concept="2Sf5sV" id="1GWnhd9UDId" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="2SaL7w" id="1GWnhd9UI3D" role="2ZfVeh">
      <node concept="3clFbS" id="1GWnhd9UI3E" role="2VODD2">
        <node concept="3cpWs8" id="1GWnhd9UI3N" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9UI3M" role="3cpWs9">
            <property role="TrG5h" value="role" />
            <node concept="3uibUv" id="1GWnhd9UI3O" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SContainmentLink" resolve="SContainmentLink" />
            </node>
            <node concept="2OqwBi" id="1GWnhd9UI6d" role="33vP2m">
              <node concept="2JrnkZ" id="1GWnhd9UI52" role="2Oq$k0">
                <node concept="2Sf5sV" id="1GWnhd9UI4u" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="1GWnhd9UI6e" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getContainmentLink()" resolve="getContainmentLink" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="1GWnhd9UI3Q" role="3cqZAp">
          <node concept="22lmx$" id="1GWnhd9UI3R" role="3clFbw">
            <node concept="3clFbC" id="1GWnhd9UI3S" role="3uHU7B">
              <node concept="2OqwBi" id="1GWnhd9UI6r" role="3uHU7B">
                <node concept="2JrnkZ" id="1GWnhd9UI5x" role="2Oq$k0">
                  <node concept="2Sf5sV" id="1GWnhd9UI4w" role="2JrQYb" />
                </node>
                <node concept="liA8E" id="1GWnhd9UI6s" role="2OqNvi">
                  <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
                </node>
              </node>
              <node concept="10Nm6u" id="1GWnhd9UI3U" role="3uHU7w" />
            </node>
            <node concept="3clFbC" id="1GWnhd9UI3V" role="3uHU7w">
              <node concept="37vLTw" id="1GWnhd9UI3W" role="3uHU7B">
                <ref role="3cqZAo" node="1GWnhd9UI3M" resolve="role" />
              </node>
              <node concept="10Nm6u" id="1GWnhd9UI3X" role="3uHU7w" />
            </node>
          </node>
          <node concept="3clFbS" id="1GWnhd9UI3Z" role="3clFbx">
            <node concept="3cpWs6" id="1GWnhd9UI40" role="3cqZAp">
              <node concept="3clFbT" id="1GWnhd9UI41" role="3cqZAk" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="1GWnhd9UI43" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9UI42" role="3cpWs9">
            <property role="TrG5h" value="count" />
            <node concept="10Oyi0" id="1GWnhd9UI44" role="1tU5fm" />
            <node concept="3cmrfG" id="1GWnhd9UI45" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="1GWnhd9UI46" role="3cqZAp">
          <node concept="2OqwBi" id="1GWnhd9UI6D" role="1DdaDG">
            <node concept="2JrnkZ" id="1GWnhd9UI60" role="2Oq$k0">
              <node concept="2Sf5sV" id="1GWnhd9UI4y" role="2JrQYb" />
            </node>
            <node concept="liA8E" id="1GWnhd9UI6E" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.getChildren(org.jetbrains.mps.openapi.language.SContainmentLink)" resolve="getChildren" />
              <node concept="2YIFZM" id="1GWnhd9UI6N" role="37wK5m">
                <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
                <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getContainmentLink(long,long,long,long,java.lang.String)" resolve="getContainmentLink" />
                <node concept="1ZRNhn" id="1GWnhd9UI6O" role="37wK5m">
                  <node concept="1adDum" id="1GWnhd9UI6P" role="2$L3a6">
                    <property role="1adDun" value="7510566157944403241L" />
                  </node>
                </node>
                <node concept="1ZRNhn" id="1GWnhd9UI6Q" role="37wK5m">
                  <node concept="1adDum" id="1GWnhd9UI6R" role="2$L3a6">
                    <property role="1adDun" value="5459137960054968729L" />
                  </node>
                </node>
                <node concept="1adDum" id="1GWnhd9UI6S" role="37wK5m">
                  <property role="1adDun" value="5566858533820257530L" />
                </node>
                <node concept="1adDum" id="1GWnhd9UI6T" role="37wK5m">
                  <property role="1adDun" value="5566858533820257605L" />
                </node>
                <node concept="Xl_RD" id="1GWnhd9UI6U" role="37wK5m">
                  <property role="Xl_RC" value="nodes" />
                </node>
              </node>
            </node>
          </node>
          <node concept="3cpWsn" id="1GWnhd9UI4c" role="1Duv9x">
            <property role="TrG5h" value="child" />
            <node concept="3uibUv" id="1GWnhd9UI4e" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
          </node>
          <node concept="3clFbS" id="1GWnhd9UI48" role="2LFqv$">
            <node concept="3clFbF" id="1GWnhd9UI49" role="3cqZAp">
              <node concept="3uNrnE" id="1GWnhd9UI4a" role="3clFbG">
                <node concept="37vLTw" id="1GWnhd9UI4b" role="2$L3a6">
                  <ref role="3cqZAo" node="1GWnhd9UI42" resolve="count" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="1GWnhd9UI4o" role="3cqZAp">
          <node concept="22lmx$" id="1GWnhd9UI4p" role="3cqZAk">
            <node concept="2OqwBi" id="1GWnhd9UI9q" role="3uHU7B">
              <node concept="37vLTw" id="1GWnhd9UI9e" role="2Oq$k0">
                <ref role="3cqZAo" node="1GWnhd9UI3M" resolve="role" />
              </node>
              <node concept="liA8E" id="1GWnhd9UI9r" role="2OqNvi">
                <ref role="37wK5l" to="c17a:~SAbstractLink.isMultiple()" resolve="isMultiple" />
              </node>
            </node>
            <node concept="3clFbC" id="1GWnhd9UI4r" role="3uHU7w">
              <node concept="37vLTw" id="1GWnhd9UI4s" role="3uHU7B">
                <ref role="3cqZAo" node="1GWnhd9UI42" resolve="count" />
              </node>
              <node concept="3cmrfG" id="1GWnhd9UI4t" role="3uHU7w">
                <property role="3cmrfH" value="1" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="2S6QgY" id="1GWnhd9UrrF">
    <property role="TrG5h" value="UnwrapMitigationOperation" />
    <property role="2ZfUl0" value="true" />
    <ref role="2ZfgGC" to="rih5:5lPV9Aggsdp" resolve="MitigationPropagation" />
    <node concept="2S6ZIM" id="1GWnhd9UrrG" role="2ZfVej">
      <node concept="3clFbS" id="1GWnhd9Uz1t" role="2VODD2">
        <node concept="3cpWs6" id="1GWnhd9Uz1r" role="3cqZAp">
          <node concept="Xl_RD" id="1GWnhd9Uz1s" role="3cqZAk">
            <property role="Xl_RC" value="Remove and / or, keep its children" />
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="1GWnhd9UrrK" role="2ZfgGD">
      <node concept="3clFbS" id="1GWnhd9UFPN" role="2VODD2">
        <node concept="3cpWs8" id="1GWnhd9UFON" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9UFOM" role="3cpWs9">
            <property role="TrG5h" value="parent" />
            <node concept="3uibUv" id="1GWnhd9UFOO" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="2OqwBi" id="1GWnhd9UFS6" role="33vP2m">
              <node concept="2JrnkZ" id="1GWnhd9UFQs" role="2Oq$k0">
                <node concept="2Sf5sV" id="1GWnhd9UFPO" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="1GWnhd9UFS7" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="1GWnhd9UFOR" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9UFOQ" role="3cpWs9">
            <property role="TrG5h" value="role" />
            <node concept="3uibUv" id="1GWnhd9UFOS" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SContainmentLink" resolve="SContainmentLink" />
            </node>
            <node concept="2OqwBi" id="1GWnhd9UFSk" role="33vP2m">
              <node concept="2JrnkZ" id="1GWnhd9UFQV" role="2Oq$k0">
                <node concept="2Sf5sV" id="1GWnhd9UFPQ" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="1GWnhd9UFSl" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getContainmentLink()" resolve="getContainmentLink" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="1GWnhd9UFOU" role="3cqZAp">
          <node concept="22lmx$" id="1GWnhd9UFOV" role="3clFbw">
            <node concept="3clFbC" id="1GWnhd9UFOW" role="3uHU7B">
              <node concept="37vLTw" id="1GWnhd9UFOX" role="3uHU7B">
                <ref role="3cqZAo" node="1GWnhd9UFOM" resolve="parent" />
              </node>
              <node concept="10Nm6u" id="1GWnhd9UFOY" role="3uHU7w" />
            </node>
            <node concept="3clFbC" id="1GWnhd9UFOZ" role="3uHU7w">
              <node concept="37vLTw" id="1GWnhd9UFP0" role="3uHU7B">
                <ref role="3cqZAo" node="1GWnhd9UFOQ" resolve="role" />
              </node>
              <node concept="10Nm6u" id="1GWnhd9UFP1" role="3uHU7w" />
            </node>
          </node>
          <node concept="3clFbS" id="1GWnhd9UFP3" role="3clFbx">
            <node concept="3cpWs6" id="1GWnhd9UFP4" role="3cqZAp" />
          </node>
        </node>
        <node concept="3cpWs8" id="1GWnhd9UFP6" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9UFP5" role="3cpWs9">
            <property role="TrG5h" value="nodes" />
            <node concept="3uibUv" id="1GWnhd9UFP7" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SContainmentLink" resolve="SContainmentLink" />
            </node>
            <node concept="2YIFZM" id="1GWnhd9UFTV" role="33vP2m">
              <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
              <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getContainmentLink(long,long,long,long,java.lang.String)" resolve="getContainmentLink" />
              <node concept="1ZRNhn" id="1GWnhd9UFTW" role="37wK5m">
                <node concept="1adDum" id="1GWnhd9UFTX" role="2$L3a6">
                  <property role="1adDun" value="7510566157944403241L" />
                </node>
              </node>
              <node concept="1ZRNhn" id="1GWnhd9UFTY" role="37wK5m">
                <node concept="1adDum" id="1GWnhd9UFTZ" role="2$L3a6">
                  <property role="1adDun" value="5459137960054968729L" />
                </node>
              </node>
              <node concept="1adDum" id="1GWnhd9UFU0" role="37wK5m">
                <property role="1adDun" value="6158088209793401689L" />
              </node>
              <node concept="1adDum" id="1GWnhd9UFU1" role="37wK5m">
                <property role="1adDun" value="6158088209793401690L" />
              </node>
              <node concept="Xl_RD" id="1GWnhd9UFU2" role="37wK5m">
                <property role="Xl_RC" value="nodes" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="1GWnhd9UFPh" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9UFPg" role="3cpWs9">
            <property role="TrG5h" value="children" />
            <node concept="3uibUv" id="1GWnhd9UFPi" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="3uibUv" id="1GWnhd9UFPj" role="11_B2D">
                <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
              </node>
            </node>
            <node concept="2ShNRf" id="1GWnhd9UFU3" role="33vP2m">
              <node concept="1pGfFk" id="1GWnhd9UFU8" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~ArrayList.&lt;init&gt;()" resolve="ArrayList" />
                <node concept="3uibUv" id="1GWnhd9UFU9" role="1pMfVU">
                  <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="1GWnhd9UFPm" role="3cqZAp">
          <node concept="2OqwBi" id="1GWnhd9UFSy" role="1DdaDG">
            <node concept="2JrnkZ" id="1GWnhd9UFRq" role="2Oq$k0">
              <node concept="2Sf5sV" id="1GWnhd9UFPS" role="2JrQYb" />
            </node>
            <node concept="liA8E" id="1GWnhd9UFSz" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.getChildren(org.jetbrains.mps.openapi.language.SContainmentLink)" resolve="getChildren" />
              <node concept="37vLTw" id="1GWnhd9UFS$" role="37wK5m">
                <ref role="3cqZAo" node="1GWnhd9UFP5" resolve="nodes" />
              </node>
            </node>
          </node>
          <node concept="3cpWsn" id="1GWnhd9UFPs" role="1Duv9x">
            <property role="TrG5h" value="child" />
            <node concept="3uibUv" id="1GWnhd9UFPu" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
          </node>
          <node concept="3clFbS" id="1GWnhd9UFPo" role="2LFqv$">
            <node concept="3clFbF" id="1GWnhd9UFPp" role="3cqZAp">
              <node concept="2OqwBi" id="1GWnhd9UFWB" role="3clFbG">
                <node concept="37vLTw" id="1GWnhd9UFUa" role="2Oq$k0">
                  <ref role="3cqZAo" node="1GWnhd9UFPg" resolve="children" />
                </node>
                <node concept="liA8E" id="1GWnhd9UFWC" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~List.add(java.lang.Object)" resolve="add" />
                  <node concept="37vLTw" id="1GWnhd9UFWD" role="37wK5m">
                    <ref role="3cqZAo" node="1GWnhd9UFPs" resolve="child" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="1GWnhd9UFPx" role="3cqZAp">
          <node concept="37vLTw" id="1GWnhd9UFPJ" role="1DdaDG">
            <ref role="3cqZAo" node="1GWnhd9UFPg" resolve="children" />
          </node>
          <node concept="3cpWsn" id="1GWnhd9UFPG" role="1Duv9x">
            <property role="TrG5h" value="child" />
            <node concept="3uibUv" id="1GWnhd9UFPI" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
          </node>
          <node concept="3clFbS" id="1GWnhd9UFPz" role="2LFqv$">
            <node concept="3clFbF" id="1GWnhd9UFP$" role="3cqZAp">
              <node concept="2OqwBi" id="1GWnhd9UFSL" role="3clFbG">
                <node concept="2JrnkZ" id="1GWnhd9UFRT" role="2Oq$k0">
                  <node concept="2Sf5sV" id="1GWnhd9UFPU" role="2JrQYb" />
                </node>
                <node concept="liA8E" id="1GWnhd9UFSM" role="2OqNvi">
                  <ref role="37wK5l" to="mhbf:~SNode.removeChild(org.jetbrains.mps.openapi.model.SNode)" resolve="removeChild" />
                  <node concept="37vLTw" id="1GWnhd9UFSN" role="37wK5m">
                    <ref role="3cqZAo" node="1GWnhd9UFPG" resolve="child" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="1GWnhd9UFPB" role="3cqZAp">
              <node concept="2OqwBi" id="1GWnhd9UFWO" role="3clFbG">
                <node concept="37vLTw" id="1GWnhd9UFUd" role="2Oq$k0">
                  <ref role="3cqZAo" node="1GWnhd9UFOM" resolve="parent" />
                </node>
                <node concept="liA8E" id="1GWnhd9UFWP" role="2OqNvi">
                  <ref role="37wK5l" to="mhbf:~SNode.insertChildBefore(org.jetbrains.mps.openapi.language.SContainmentLink,org.jetbrains.mps.openapi.model.SNode,org.jetbrains.mps.openapi.model.SNode)" resolve="insertChildBefore" />
                  <node concept="37vLTw" id="1GWnhd9UFWQ" role="37wK5m">
                    <ref role="3cqZAo" node="1GWnhd9UFOQ" resolve="role" />
                  </node>
                  <node concept="37vLTw" id="1GWnhd9UFWR" role="37wK5m">
                    <ref role="3cqZAo" node="1GWnhd9UFPG" resolve="child" />
                  </node>
                  <node concept="2Sf5sV" id="1GWnhd9UFWS" role="37wK5m" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="1GWnhd9UFPK" role="3cqZAp">
          <node concept="2OqwBi" id="1GWnhd9UFX3" role="3clFbG">
            <node concept="37vLTw" id="1GWnhd9UFUi" role="2Oq$k0">
              <ref role="3cqZAo" node="1GWnhd9UFOM" resolve="parent" />
            </node>
            <node concept="liA8E" id="1GWnhd9UFX4" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.removeChild(org.jetbrains.mps.openapi.model.SNode)" resolve="removeChild" />
              <node concept="2Sf5sV" id="1GWnhd9UFX5" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="2SaL7w" id="1GWnhd9UI3H" role="2ZfVeh">
      <node concept="3clFbS" id="1GWnhd9UI3I" role="2VODD2">
        <node concept="3cpWs8" id="1GWnhd9UL5p" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9UL5o" role="3cpWs9">
            <property role="TrG5h" value="role" />
            <node concept="3uibUv" id="1GWnhd9UL5q" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SContainmentLink" resolve="SContainmentLink" />
            </node>
            <node concept="2OqwBi" id="1GWnhd9UL7N" role="33vP2m">
              <node concept="2JrnkZ" id="1GWnhd9UL6C" role="2Oq$k0">
                <node concept="2Sf5sV" id="1GWnhd9UL64" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="1GWnhd9UL7O" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getContainmentLink()" resolve="getContainmentLink" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="1GWnhd9UL5s" role="3cqZAp">
          <node concept="22lmx$" id="1GWnhd9UL5t" role="3clFbw">
            <node concept="3clFbC" id="1GWnhd9UL5u" role="3uHU7B">
              <node concept="2OqwBi" id="1GWnhd9UL81" role="3uHU7B">
                <node concept="2JrnkZ" id="1GWnhd9UL77" role="2Oq$k0">
                  <node concept="2Sf5sV" id="1GWnhd9UL66" role="2JrQYb" />
                </node>
                <node concept="liA8E" id="1GWnhd9UL82" role="2OqNvi">
                  <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
                </node>
              </node>
              <node concept="10Nm6u" id="1GWnhd9UL5w" role="3uHU7w" />
            </node>
            <node concept="3clFbC" id="1GWnhd9UL5x" role="3uHU7w">
              <node concept="37vLTw" id="1GWnhd9UL5y" role="3uHU7B">
                <ref role="3cqZAo" node="1GWnhd9UL5o" resolve="role" />
              </node>
              <node concept="10Nm6u" id="1GWnhd9UL5z" role="3uHU7w" />
            </node>
          </node>
          <node concept="3clFbS" id="1GWnhd9UL5_" role="3clFbx">
            <node concept="3cpWs6" id="1GWnhd9UL5A" role="3cqZAp">
              <node concept="3clFbT" id="1GWnhd9UL5B" role="3cqZAk" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="1GWnhd9UL5D" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9UL5C" role="3cpWs9">
            <property role="TrG5h" value="count" />
            <node concept="10Oyi0" id="1GWnhd9UL5E" role="1tU5fm" />
            <node concept="3cmrfG" id="1GWnhd9UL5F" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="1GWnhd9UL5G" role="3cqZAp">
          <node concept="2OqwBi" id="1GWnhd9UL8f" role="1DdaDG">
            <node concept="2JrnkZ" id="1GWnhd9UL7A" role="2Oq$k0">
              <node concept="2Sf5sV" id="1GWnhd9UL68" role="2JrQYb" />
            </node>
            <node concept="liA8E" id="1GWnhd9UL8g" role="2OqNvi">
              <ref role="37wK5l" to="mhbf:~SNode.getChildren(org.jetbrains.mps.openapi.language.SContainmentLink)" resolve="getChildren" />
              <node concept="2YIFZM" id="1GWnhd9UL8p" role="37wK5m">
                <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
                <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getContainmentLink(long,long,long,long,java.lang.String)" resolve="getContainmentLink" />
                <node concept="1ZRNhn" id="1GWnhd9UL8q" role="37wK5m">
                  <node concept="1adDum" id="1GWnhd9UL8r" role="2$L3a6">
                    <property role="1adDun" value="7510566157944403241L" />
                  </node>
                </node>
                <node concept="1ZRNhn" id="1GWnhd9UL8s" role="37wK5m">
                  <node concept="1adDum" id="1GWnhd9UL8t" role="2$L3a6">
                    <property role="1adDun" value="5459137960054968729L" />
                  </node>
                </node>
                <node concept="1adDum" id="1GWnhd9UL8u" role="37wK5m">
                  <property role="1adDun" value="6158088209793401689L" />
                </node>
                <node concept="1adDum" id="1GWnhd9UL8v" role="37wK5m">
                  <property role="1adDun" value="6158088209793401690L" />
                </node>
                <node concept="Xl_RD" id="1GWnhd9UL8w" role="37wK5m">
                  <property role="Xl_RC" value="nodes" />
                </node>
              </node>
            </node>
          </node>
          <node concept="3cpWsn" id="1GWnhd9UL5M" role="1Duv9x">
            <property role="TrG5h" value="child" />
            <node concept="3uibUv" id="1GWnhd9UL5O" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
          </node>
          <node concept="3clFbS" id="1GWnhd9UL5I" role="2LFqv$">
            <node concept="3clFbF" id="1GWnhd9UL5J" role="3cqZAp">
              <node concept="3uNrnE" id="1GWnhd9UL5K" role="3clFbG">
                <node concept="37vLTw" id="1GWnhd9UL5L" role="2$L3a6">
                  <ref role="3cqZAo" node="1GWnhd9UL5C" resolve="count" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="1GWnhd9UL5Y" role="3cqZAp">
          <node concept="22lmx$" id="1GWnhd9UL5Z" role="3cqZAk">
            <node concept="2OqwBi" id="1GWnhd9ULb0" role="3uHU7B">
              <node concept="37vLTw" id="1GWnhd9ULaO" role="2Oq$k0">
                <ref role="3cqZAo" node="1GWnhd9UL5o" resolve="role" />
              </node>
              <node concept="liA8E" id="1GWnhd9ULb1" role="2OqNvi">
                <ref role="37wK5l" to="c17a:~SAbstractLink.isMultiple()" resolve="isMultiple" />
              </node>
            </node>
            <node concept="3clFbC" id="1GWnhd9UL61" role="3uHU7w">
              <node concept="37vLTw" id="1GWnhd9UL62" role="3uHU7B">
                <ref role="3cqZAo" node="1GWnhd9UL5C" resolve="count" />
              </node>
              <node concept="3cmrfG" id="1GWnhd9UL63" role="3uHU7w">
                <property role="3cmrfH" value="1" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="2S6QgY" id="1GWnhd9Xe$6">
    <property role="TrG5h" value="RemoveAttackTreeEntry" />
    <property role="2ZfUl0" value="true" />
    <ref role="2ZfgGC" to="rih5:4P1t5ufdljS" resolve="AttackTreeNode" />
    <node concept="2S6ZIM" id="1GWnhd9Xe$7" role="2ZfVej">
      <node concept="3clFbS" id="1GWnhd9XeCH" role="2VODD2">
        <node concept="3cpWs6" id="1GWnhd9XeCF" role="3cqZAp">
          <node concept="Xl_RD" id="1GWnhd9XeCG" role="3cqZAk">
            <property role="Xl_RC" value="Remove this entry" />
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="1GWnhd9Xe$b" role="2ZfgGD">
      <node concept="3clFbS" id="1GWnhd9XoPm" role="2VODD2">
        <node concept="3cpWs8" id="1GWnhd9XoPa" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9XoP9" role="3cpWs9">
            <property role="TrG5h" value="parent" />
            <node concept="3uibUv" id="1GWnhd9XoPb" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="2OqwBi" id="1GWnhd9XoPV" role="33vP2m">
              <node concept="2JrnkZ" id="1GWnhd9XoPI" role="2Oq$k0">
                <node concept="2Sf5sV" id="1GWnhd9XoPn" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="1GWnhd9XoPW" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="1GWnhd9XoPd" role="3cqZAp">
          <node concept="3y3z36" id="1GWnhd9XoPe" role="3clFbw">
            <node concept="37vLTw" id="1GWnhd9XoPf" role="3uHU7B">
              <ref role="3cqZAo" node="1GWnhd9XoP9" resolve="parent" />
            </node>
            <node concept="10Nm6u" id="1GWnhd9XoPg" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="1GWnhd9XoPi" role="3clFbx">
            <node concept="3clFbF" id="1GWnhd9XoPj" role="3cqZAp">
              <node concept="2OqwBi" id="1GWnhd9XoQm" role="3clFbG">
                <node concept="37vLTw" id="1GWnhd9XoQ9" role="2Oq$k0">
                  <ref role="3cqZAo" node="1GWnhd9XoP9" resolve="parent" />
                </node>
                <node concept="liA8E" id="1GWnhd9XoQn" role="2OqNvi">
                  <ref role="37wK5l" to="mhbf:~SNode.removeChild(org.jetbrains.mps.openapi.model.SNode)" resolve="removeChild" />
                  <node concept="2Sf5sV" id="1GWnhd9XoQo" role="37wK5m" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="2SaL7w" id="1GWnhd9Xe_s" role="2ZfVeh">
      <node concept="3clFbS" id="1GWnhd9Xkql" role="2VODD2">
        <node concept="3cpWs6" id="1GWnhd9Xkqh" role="3cqZAp">
          <node concept="3y3z36" id="1GWnhd9Xkqi" role="3cqZAk">
            <node concept="2OqwBi" id="1GWnhd9XkqT" role="3uHU7B">
              <node concept="2JrnkZ" id="1GWnhd9XkqG" role="2Oq$k0">
                <node concept="2Sf5sV" id="1GWnhd9Xkqm" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="1GWnhd9XkqU" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
              </node>
            </node>
            <node concept="10Nm6u" id="1GWnhd9Xkqk" role="3uHU7w" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="2S6QgY" id="1GWnhd9XeAk">
    <property role="TrG5h" value="RemoveMitigationEntry" />
    <property role="2ZfUl0" value="true" />
    <ref role="2ZfgGC" to="rih5:5lPV9Aggsdo" resolve="MitigationNode" />
    <node concept="2S6ZIM" id="1GWnhd9XeAl" role="2ZfVej">
      <node concept="3clFbS" id="1GWnhd9Xhxw" role="2VODD2">
        <node concept="3cpWs6" id="1GWnhd9Xhxu" role="3cqZAp">
          <node concept="Xl_RD" id="1GWnhd9Xhxv" role="3cqZAk">
            <property role="Xl_RC" value="Remove this entry" />
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="1GWnhd9XeAp" role="2ZfgGD">
      <node concept="3clFbS" id="1GWnhd9XphU" role="2VODD2">
        <node concept="3cpWs8" id="1GWnhd9XphI" role="3cqZAp">
          <node concept="3cpWsn" id="1GWnhd9XphH" role="3cpWs9">
            <property role="TrG5h" value="parent" />
            <node concept="3uibUv" id="1GWnhd9XphJ" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="2OqwBi" id="1GWnhd9Xpiv" role="33vP2m">
              <node concept="2JrnkZ" id="1GWnhd9Xpii" role="2Oq$k0">
                <node concept="2Sf5sV" id="1GWnhd9XphV" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="1GWnhd9Xpiw" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="1GWnhd9XphL" role="3cqZAp">
          <node concept="3y3z36" id="1GWnhd9XphM" role="3clFbw">
            <node concept="37vLTw" id="1GWnhd9XphN" role="3uHU7B">
              <ref role="3cqZAo" node="1GWnhd9XphH" resolve="parent" />
            </node>
            <node concept="10Nm6u" id="1GWnhd9XphO" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="1GWnhd9XphQ" role="3clFbx">
            <node concept="3clFbF" id="1GWnhd9XphR" role="3cqZAp">
              <node concept="2OqwBi" id="1GWnhd9XpiU" role="3clFbG">
                <node concept="37vLTw" id="1GWnhd9XpiH" role="2Oq$k0">
                  <ref role="3cqZAo" node="1GWnhd9XphH" resolve="parent" />
                </node>
                <node concept="liA8E" id="1GWnhd9XpiV" role="2OqNvi">
                  <ref role="37wK5l" to="mhbf:~SNode.removeChild(org.jetbrains.mps.openapi.model.SNode)" resolve="removeChild" />
                  <node concept="2Sf5sV" id="1GWnhd9XpiW" role="37wK5m" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="2SaL7w" id="1GWnhd9XeBE" role="2ZfVeh">
      <node concept="3clFbS" id="1GWnhd9XmBL" role="2VODD2">
        <node concept="3cpWs6" id="1GWnhd9XmBH" role="3cqZAp">
          <node concept="3y3z36" id="1GWnhd9XmBI" role="3cqZAk">
            <node concept="2OqwBi" id="1GWnhd9XmCl" role="3uHU7B">
              <node concept="2JrnkZ" id="1GWnhd9XmC8" role="2Oq$k0">
                <node concept="2Sf5sV" id="1GWnhd9XmBM" role="2JrQYb" />
              </node>
              <node concept="liA8E" id="1GWnhd9XmCm" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
              </node>
            </node>
            <node concept="10Nm6u" id="1GWnhd9XmBK" role="3uHU7w" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="2S6QgY" id="46nwAflIsyc">
    <property role="TrG5h" value="EditDescription" />
    <property role="2ZfUl0" value="true" />
    <ref role="2ZfgGC" to="rih5:4P1t5ufdlks" resolve="IArqnElement" />
    <node concept="2S6ZIM" id="46nwAflIsyd" role="2ZfVej">
      <node concept="3clFbS" id="46nwAflIsye" role="2VODD2">
        <node concept="3cpWs6" id="46nwAflIsyf" role="3cqZAp">
          <node concept="Xl_RD" id="46nwAflIsyg" role="3cqZAk">
            <property role="Xl_RC" value="Edit description" />
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="46nwAflIsyh" role="2ZfgGD">
      <node concept="3clFbS" id="46nwAflItiE" role="2VODD2">
        <node concept="3cpWs8" id="46nwAflItin" role="3cqZAp">
          <node concept="3cpWsn" id="46nwAflItim" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="46nwAflItio" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="46nwAflItnN" role="33vP2m">
              <node concept="2YIFZM" id="46nwAflItj6" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="46nwAflItnO" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="46nwAflItnP" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.actions" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="46nwAflItis" role="3cqZAp">
          <node concept="2ZW3vV" id="46nwAflItiv" role="3clFbw">
            <node concept="37vLTw" id="46nwAflItit" role="2ZW6bz">
              <ref role="3cqZAo" node="46nwAflItim" resolve="actions" />
            </node>
            <node concept="3uibUv" id="46nwAflItiu" role="2ZW6by">
              <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
            </node>
          </node>
          <node concept="3clFbS" id="46nwAflItix" role="3clFbx">
            <node concept="3clFbF" id="46nwAflItiy" role="3cqZAp">
              <node concept="2OqwBi" id="46nwAflItjk" role="3clFbG">
                <node concept="1eOMI4" id="46nwAflItiB" role="2Oq$k0">
                  <node concept="10QFUN" id="46nwAflIti$" role="1eOMHV">
                    <node concept="37vLTw" id="46nwAflIti_" role="10QFUP">
                      <ref role="3cqZAo" node="46nwAflItim" resolve="actions" />
                    </node>
                    <node concept="3uibUv" id="46nwAflItiA" role="10QFUM">
                      <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="46nwAflItjl" role="2OqNvi">
                  <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                  <node concept="2Sf5sV" id="46nwAflItjm" role="37wK5m" />
                  <node concept="Xl_RD" id="46nwAflItjn" role="37wK5m">
                    <property role="Xl_RC" value="editDescription" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="2S6QgY" id="5a1sqSFG0rb">
    <property role="TrG5h" value="EditText" />
    <property role="2ZfUl0" value="false" />
    <ref role="2ZfgGC" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="2S6ZIM" id="5a1sqSFG0rc" role="2ZfVej">
      <node concept="3clFbS" id="5a1sqSFG3qt" role="2VODD2">
        <node concept="3cpWs8" id="5a1sqSFG3q4" role="3cqZAp">
          <node concept="3cpWsn" id="5a1sqSFG3q3" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="5a1sqSFG3q5" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="5a1sqSFG3v$" role="33vP2m">
              <node concept="2YIFZM" id="5a1sqSFG3qT" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="5a1sqSFG3v_" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="5a1sqSFG3vA" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.actions" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="5a1sqSFG3qa" role="3cqZAp">
          <node concept="3cpWsn" id="5a1sqSFG3q9" role="3cpWs9">
            <property role="TrG5h" value="property" />
            <node concept="3uibUv" id="5a1sqSFG3qb" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="1eOMI4" id="5a1sqSFG3qo" role="33vP2m">
              <node concept="3K4zz7" id="5a1sqSFG3qn" role="1eOMHV">
                <node concept="2ZW3vV" id="5a1sqSFG3qe" role="3K4Cdx">
                  <node concept="37vLTw" id="5a1sqSFG3qc" role="2ZW6bz">
                    <ref role="3cqZAo" node="5a1sqSFG3q3" resolve="actions" />
                  </node>
                  <node concept="3uibUv" id="5a1sqSFG3qd" role="2ZW6by">
                    <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                  </node>
                </node>
                <node concept="2OqwBi" id="5a1sqSFG3r7" role="3K4E3e">
                  <node concept="1eOMI4" id="5a1sqSFG3qj" role="2Oq$k0">
                    <node concept="10QFUN" id="5a1sqSFG3qg" role="1eOMHV">
                      <node concept="37vLTw" id="5a1sqSFG3qh" role="10QFUP">
                        <ref role="3cqZAo" node="5a1sqSFG3q3" resolve="actions" />
                      </node>
                      <node concept="3uibUv" id="5a1sqSFG3qi" role="10QFUM">
                        <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                      </node>
                    </node>
                  </node>
                  <node concept="liA8E" id="5a1sqSFG3r8" role="2OqNvi">
                    <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                    <node concept="2Sf5sV" id="5a1sqSFG3r9" role="37wK5m" />
                    <node concept="Xl_RD" id="5a1sqSFG3ra" role="37wK5m">
                      <property role="Xl_RC" value="textProperty" />
                    </node>
                  </node>
                </node>
                <node concept="10Nm6u" id="5a1sqSFG3qm" role="3K4GZi" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="5a1sqSFG3qp" role="3cqZAp">
          <node concept="3cpWs3" id="5a1sqSFG3qq" role="3cqZAk">
            <node concept="Xl_RD" id="5a1sqSFG3qr" role="3uHU7B">
              <property role="Xl_RC" value="Edit " />
            </node>
            <node concept="37vLTw" id="5a1sqSFG3qs" role="3uHU7w">
              <ref role="3cqZAo" node="5a1sqSFG3q9" resolve="property" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="5a1sqSFG0rg" role="2ZfgGD">
      <node concept="3clFbS" id="5a1sqSFG0rh" role="2VODD2">
        <node concept="3cpWs8" id="5a1sqSFG0ri" role="3cqZAp">
          <node concept="3cpWsn" id="5a1sqSFG0rj" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="5a1sqSFG0rk" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="5a1sqSFG0rl" role="33vP2m">
              <node concept="2YIFZM" id="5a1sqSFG0rm" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="5a1sqSFG0rn" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="5a1sqSFG0ro" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.actions" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="5a1sqSFG0rp" role="3cqZAp">
          <node concept="2ZW3vV" id="5a1sqSFG0rq" role="3clFbw">
            <node concept="37vLTw" id="5a1sqSFG0rr" role="2ZW6bz">
              <ref role="3cqZAo" node="5a1sqSFG0rj" resolve="actions" />
            </node>
            <node concept="3uibUv" id="5a1sqSFG0rs" role="2ZW6by">
              <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
            </node>
          </node>
          <node concept="3clFbS" id="5a1sqSFG0rt" role="3clFbx">
            <node concept="3clFbF" id="5a1sqSFG0ru" role="3cqZAp">
              <node concept="2OqwBi" id="5a1sqSFG0rv" role="3clFbG">
                <node concept="1eOMI4" id="5a1sqSFG0rw" role="2Oq$k0">
                  <node concept="10QFUN" id="5a1sqSFG0rx" role="1eOMHV">
                    <node concept="37vLTw" id="5a1sqSFG0ry" role="10QFUP">
                      <ref role="3cqZAo" node="5a1sqSFG0rj" resolve="actions" />
                    </node>
                    <node concept="3uibUv" id="5a1sqSFG0rz" role="10QFUM">
                      <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="5a1sqSFG0r$" role="2OqNvi">
                  <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                  <node concept="2Sf5sV" id="5a1sqSFG0r_" role="37wK5m" />
                  <node concept="Xl_RD" id="5a1sqSFG0rA" role="37wK5m">
                    <property role="Xl_RC" value="editText" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="2SaL7w" id="5a1sqSFG4y7" role="2ZfVeh">
      <node concept="3clFbS" id="5a1sqSFG4y8" role="2VODD2">
        <node concept="3cpWs8" id="5a1sqSFG4yd" role="3cqZAp">
          <node concept="3cpWsn" id="5a1sqSFG4yc" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="5a1sqSFG4ye" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="5a1sqSFG4BA" role="33vP2m">
              <node concept="2YIFZM" id="5a1sqSFG4yV" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="5a1sqSFG4BB" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="5a1sqSFG4BC" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.actions" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="5a1sqSFG4yi" role="3cqZAp">
          <node concept="1Wc70l" id="5a1sqSFG4yj" role="3cqZAk">
            <node concept="2ZW3vV" id="5a1sqSFG4ym" role="3uHU7B">
              <node concept="37vLTw" id="5a1sqSFG4yk" role="2ZW6bz">
                <ref role="3cqZAo" node="5a1sqSFG4yc" resolve="actions" />
              </node>
              <node concept="3uibUv" id="5a1sqSFG4yl" role="2ZW6by">
                <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
              </node>
            </node>
            <node concept="3y3z36" id="5a1sqSFG4yn" role="3uHU7w">
              <node concept="2OqwBi" id="5a1sqSFG4z9" role="3uHU7B">
                <node concept="1eOMI4" id="5a1sqSFG4ys" role="2Oq$k0">
                  <node concept="10QFUN" id="5a1sqSFG4yp" role="1eOMHV">
                    <node concept="37vLTw" id="5a1sqSFG4yq" role="10QFUP">
                      <ref role="3cqZAo" node="5a1sqSFG4yc" resolve="actions" />
                    </node>
                    <node concept="3uibUv" id="5a1sqSFG4yr" role="10QFUM">
                      <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="5a1sqSFG4za" role="2OqNvi">
                  <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                  <node concept="2Sf5sV" id="5a1sqSFG4zb" role="37wK5m" />
                  <node concept="Xl_RD" id="5a1sqSFG4zc" role="37wK5m">
                    <property role="Xl_RC" value="textProperty" />
                  </node>
                </node>
              </node>
              <node concept="10Nm6u" id="5a1sqSFG4yv" role="3uHU7w" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="2S6QgY" id="78eItp0wUN7">
    <property role="TrG5h" value="DrawAttackTree" />
    <property role="2ZfUl0" value="true" />
    <ref role="2ZfgGC" to="rih5:4P1t5ufdlks" resolve="IArqnElement" />
    <node concept="2S6ZIM" id="78eItp0wUN8" role="2ZfVej">
      <node concept="3clFbS" id="78eItp0x7Ze" role="2VODD2">
        <node concept="3cpWs6" id="78eItp0x7Zc" role="3cqZAp">
          <node concept="Xl_RD" id="78eItp0x7Zd" role="3cqZAk">
            <property role="Xl_RC" value="Draw attack tree" />
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="78eItp0wUNA" role="2ZfgGD">
      <node concept="3clFbS" id="78eItp0wUNB" role="2VODD2">
        <node concept="3cpWs8" id="78eItp0wUNC" role="3cqZAp">
          <node concept="3cpWsn" id="78eItp0wUND" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="78eItp0wUNE" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="78eItp0wUNF" role="33vP2m">
              <node concept="2YIFZM" id="78eItp0wUNG" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="78eItp0wUNH" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="78eItp0wUNI" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.actions" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="78eItp0wUNJ" role="3cqZAp">
          <node concept="2ZW3vV" id="78eItp0wUNK" role="3clFbw">
            <node concept="37vLTw" id="78eItp0wUNL" role="2ZW6bz">
              <ref role="3cqZAo" node="78eItp0wUND" resolve="actions" />
            </node>
            <node concept="3uibUv" id="78eItp0wUNM" role="2ZW6by">
              <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
            </node>
          </node>
          <node concept="3clFbS" id="78eItp0wUNN" role="3clFbx">
            <node concept="3clFbF" id="78eItp0wUNO" role="3cqZAp">
              <node concept="2OqwBi" id="78eItp0wUNP" role="3clFbG">
                <node concept="1eOMI4" id="78eItp0wUNQ" role="2Oq$k0">
                  <node concept="10QFUN" id="78eItp0wUNR" role="1eOMHV">
                    <node concept="37vLTw" id="78eItp0wUNS" role="10QFUP">
                      <ref role="3cqZAo" node="78eItp0wUND" resolve="actions" />
                    </node>
                    <node concept="3uibUv" id="78eItp0wUNT" role="10QFUM">
                      <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="78eItp0wUNU" role="2OqNvi">
                  <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                  <node concept="2Sf5sV" id="78eItp0wUNV" role="37wK5m" />
                  <node concept="Xl_RD" id="78eItp0wUNW" role="37wK5m">
                    <property role="Xl_RC" value="drawTree" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="2SaL7w" id="78eItp0wUNX" role="2ZfVeh">
      <node concept="3clFbS" id="78eItp0wUNY" role="2VODD2">
        <node concept="3cpWs8" id="78eItp0wUNZ" role="3cqZAp">
          <node concept="3cpWsn" id="78eItp0wUO0" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="78eItp0wUO1" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="78eItp0wUO2" role="33vP2m">
              <node concept="2YIFZM" id="78eItp0wUO3" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="78eItp0wUO4" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="78eItp0wUO5" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.actions" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="78eItp0wUO6" role="3cqZAp">
          <node concept="1Wc70l" id="78eItp0wUO7" role="3cqZAk">
            <node concept="2ZW3vV" id="78eItp0wUO8" role="3uHU7B">
              <node concept="37vLTw" id="78eItp0wUO9" role="2ZW6bz">
                <ref role="3cqZAo" node="78eItp0wUO0" resolve="actions" />
              </node>
              <node concept="3uibUv" id="78eItp0wUOa" role="2ZW6by">
                <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
              </node>
            </node>
            <node concept="3y3z36" id="78eItp0wUOb" role="3uHU7w">
              <node concept="2OqwBi" id="78eItp0wUOc" role="3uHU7B">
                <node concept="1eOMI4" id="78eItp0wUOd" role="2Oq$k0">
                  <node concept="10QFUN" id="78eItp0wUOe" role="1eOMHV">
                    <node concept="37vLTw" id="78eItp0wUOf" role="10QFUP">
                      <ref role="3cqZAo" node="78eItp0wUO0" resolve="actions" />
                    </node>
                    <node concept="3uibUv" id="78eItp0wUOg" role="10QFUM">
                      <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="78eItp0wUOh" role="2OqNvi">
                  <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                  <node concept="2Sf5sV" id="78eItp0wUOi" role="37wK5m" />
                  <node concept="Xl_RD" id="78eItp0wUOj" role="37wK5m">
                    <property role="Xl_RC" value="treeElement" />
                  </node>
                </node>
              </node>
              <node concept="10Nm6u" id="78eItp0wUOk" role="3uHU7w" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="2S6QgY" id="T6XkNXPvZS">
    <property role="TrG5h" value="DrawItem" />
    <property role="2ZfUl0" value="true" />
    <ref role="2ZfgGC" to="rih5:4P1t5ufdlks" resolve="IArqnElement" />
    <node concept="2S6ZIM" id="T6XkNXPvZT" role="2ZfVej">
      <node concept="3clFbS" id="T6XkNXPvZU" role="2VODD2">
        <node concept="3cpWs6" id="T6XkNXPvZV" role="3cqZAp">
          <node concept="Xl_RD" id="T6XkNXPvZW" role="3cqZAk">
            <property role="Xl_RC" value="Draw diagram" />
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="T6XkNXPvZX" role="2ZfgGD">
      <node concept="3clFbS" id="T6XkNXPvZY" role="2VODD2">
        <node concept="3cpWs8" id="T6XkNXPvZZ" role="3cqZAp">
          <node concept="3cpWsn" id="T6XkNXPw00" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="T6XkNXPw01" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="T6XkNXPw02" role="33vP2m">
              <node concept="2YIFZM" id="T6XkNXPw03" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="T6XkNXPw04" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="T6XkNXPw05" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.actions" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="T6XkNXPw06" role="3cqZAp">
          <node concept="2ZW3vV" id="T6XkNXPw07" role="3clFbw">
            <node concept="37vLTw" id="T6XkNXPw08" role="2ZW6bz">
              <ref role="3cqZAo" node="T6XkNXPw00" resolve="actions" />
            </node>
            <node concept="3uibUv" id="T6XkNXPw09" role="2ZW6by">
              <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
            </node>
          </node>
          <node concept="3clFbS" id="T6XkNXPw0a" role="3clFbx">
            <node concept="3clFbF" id="T6XkNXPw0b" role="3cqZAp">
              <node concept="2OqwBi" id="T6XkNXPw0c" role="3clFbG">
                <node concept="1eOMI4" id="T6XkNXPw0d" role="2Oq$k0">
                  <node concept="10QFUN" id="T6XkNXPw0e" role="1eOMHV">
                    <node concept="37vLTw" id="T6XkNXPw0f" role="10QFUP">
                      <ref role="3cqZAo" node="T6XkNXPw00" resolve="actions" />
                    </node>
                    <node concept="3uibUv" id="T6XkNXPw0g" role="10QFUM">
                      <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="T6XkNXPw0h" role="2OqNvi">
                  <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                  <node concept="2Sf5sV" id="T6XkNXPw0i" role="37wK5m" />
                  <node concept="Xl_RD" id="T6XkNXPw0j" role="37wK5m">
                    <property role="Xl_RC" value="drawItem" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="2SaL7w" id="T6XkNXPw0k" role="2ZfVeh">
      <node concept="3clFbS" id="T6XkNXPw0l" role="2VODD2">
        <node concept="3cpWs8" id="T6XkNXPw0m" role="3cqZAp">
          <node concept="3cpWsn" id="T6XkNXPw0n" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="T6XkNXPw0o" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="T6XkNXPw0p" role="33vP2m">
              <node concept="2YIFZM" id="T6XkNXPw0q" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="T6XkNXPw0r" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="T6XkNXPw0s" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.actions" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="T6XkNXPw0t" role="3cqZAp">
          <node concept="1Wc70l" id="T6XkNXPw0u" role="3cqZAk">
            <node concept="2ZW3vV" id="T6XkNXPw0v" role="3uHU7B">
              <node concept="37vLTw" id="T6XkNXPw0w" role="2ZW6bz">
                <ref role="3cqZAo" node="T6XkNXPw0n" resolve="actions" />
              </node>
              <node concept="3uibUv" id="T6XkNXPw0x" role="2ZW6by">
                <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
              </node>
            </node>
            <node concept="3y3z36" id="T6XkNXPw0y" role="3uHU7w">
              <node concept="2OqwBi" id="T6XkNXPw0z" role="3uHU7B">
                <node concept="1eOMI4" id="T6XkNXPw0$" role="2Oq$k0">
                  <node concept="10QFUN" id="T6XkNXPw0_" role="1eOMHV">
                    <node concept="37vLTw" id="T6XkNXPw0A" role="10QFUP">
                      <ref role="3cqZAo" node="T6XkNXPw0n" resolve="actions" />
                    </node>
                    <node concept="3uibUv" id="T6XkNXPw0B" role="10QFUM">
                      <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="T6XkNXPw0C" role="2OqNvi">
                  <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                  <node concept="2Sf5sV" id="T6XkNXPw0D" role="37wK5m" />
                  <node concept="Xl_RD" id="T6XkNXPw0E" role="37wK5m">
                    <property role="Xl_RC" value="itemElement" />
                  </node>
                </node>
              </node>
              <node concept="10Nm6u" id="T6XkNXPw0F" role="3uHU7w" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="2S6QgY" id="T6XkNXPzuC">
    <property role="TrG5h" value="ExportReport" />
    <property role="2ZfUl0" value="true" />
    <ref role="2ZfgGC" to="rih5:T6XkNXPeV6" resolve="Report" />
    <node concept="2S6ZIM" id="T6XkNXPzuD" role="2ZfVej">
      <node concept="3clFbS" id="T6XkNXPzuE" role="2VODD2">
        <node concept="3cpWs6" id="T6XkNXPzuF" role="3cqZAp">
          <node concept="Xl_RD" id="T6XkNXPzuG" role="3cqZAk">
            <property role="Xl_RC" value="Export to PDF" />
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="T6XkNXPzuH" role="2ZfgGD">
      <node concept="3clFbS" id="T6XkNXPzuI" role="2VODD2">
        <node concept="3cpWs8" id="T6XkNXPzuJ" role="3cqZAp">
          <node concept="3cpWsn" id="T6XkNXPzuK" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="T6XkNXPzuL" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="T6XkNXPzuM" role="33vP2m">
              <node concept="2YIFZM" id="T6XkNXPzuN" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="T6XkNXPzuO" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="T6XkNXPzuP" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.actions" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="T6XkNXPzuQ" role="3cqZAp">
          <node concept="2ZW3vV" id="T6XkNXPzuR" role="3clFbw">
            <node concept="37vLTw" id="T6XkNXPzuS" role="2ZW6bz">
              <ref role="3cqZAo" node="T6XkNXPzuK" resolve="actions" />
            </node>
            <node concept="3uibUv" id="T6XkNXPzuT" role="2ZW6by">
              <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
            </node>
          </node>
          <node concept="3clFbS" id="T6XkNXPzuU" role="3clFbx">
            <node concept="3clFbF" id="T6XkNXPzuV" role="3cqZAp">
              <node concept="2OqwBi" id="T6XkNXPzuW" role="3clFbG">
                <node concept="1eOMI4" id="T6XkNXPzuX" role="2Oq$k0">
                  <node concept="10QFUN" id="T6XkNXPzuY" role="1eOMHV">
                    <node concept="37vLTw" id="T6XkNXPzuZ" role="10QFUP">
                      <ref role="3cqZAo" node="T6XkNXPzuK" resolve="actions" />
                    </node>
                    <node concept="3uibUv" id="T6XkNXPzv0" role="10QFUM">
                      <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="T6XkNXPzv1" role="2OqNvi">
                  <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                  <node concept="2Sf5sV" id="T6XkNXPzv2" role="37wK5m" />
                  <node concept="Xl_RD" id="T6XkNXPzv3" role="37wK5m">
                    <property role="Xl_RC" value="exportReport" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="2S6QgY" id="3V6KUF7IaSm">
    <property role="TrG5h" value="ShowProposals" />
    <property role="2ZfUl0" value="true" />
    <ref role="2ZfgGC" to="rih5:4P1t5ufdlks" resolve="IArqnElement" />
    <node concept="2S6ZIM" id="3V6KUF7IaSn" role="2ZfVej">
      <node concept="3clFbS" id="3V6KUF7IaSo" role="2VODD2">
        <node concept="3cpWs6" id="3V6KUF7IaSp" role="3cqZAp">
          <node concept="Xl_RD" id="3V6KUF7IaSq" role="3cqZAk">
            <property role="Xl_RC" value="Show Assistant Proposals" />
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="3V6KUF7IaSr" role="2ZfgGD">
      <node concept="3clFbS" id="3V6KUF7IaSs" role="2VODD2">
        <node concept="3cpWs8" id="3V6KUF7IaSt" role="3cqZAp">
          <node concept="3cpWsn" id="3V6KUF7IaSu" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="3V6KUF7IaSv" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="3V6KUF7IaSw" role="33vP2m">
              <node concept="2YIFZM" id="3V6KUF7IaSx" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="3V6KUF7IaSy" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="3V6KUF7IaSz" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.actions" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="3V6KUF7IaS$" role="3cqZAp">
          <node concept="2ZW3vV" id="3V6KUF7IaS_" role="3clFbw">
            <node concept="37vLTw" id="3V6KUF7IaSA" role="2ZW6bz">
              <ref role="3cqZAo" node="3V6KUF7IaSu" resolve="actions" />
            </node>
            <node concept="3uibUv" id="3V6KUF7IaSB" role="2ZW6by">
              <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
            </node>
          </node>
          <node concept="3clFbS" id="3V6KUF7IaSC" role="3clFbx">
            <node concept="3clFbF" id="3V6KUF7IaSD" role="3cqZAp">
              <node concept="2OqwBi" id="3V6KUF7IaSE" role="3clFbG">
                <node concept="1eOMI4" id="3V6KUF7IaSF" role="2Oq$k0">
                  <node concept="10QFUN" id="3V6KUF7IaSG" role="1eOMHV">
                    <node concept="37vLTw" id="3V6KUF7IaSH" role="10QFUP">
                      <ref role="3cqZAo" node="3V6KUF7IaSu" resolve="actions" />
                    </node>
                    <node concept="3uibUv" id="3V6KUF7IaSI" role="10QFUM">
                      <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="3V6KUF7IaSJ" role="2OqNvi">
                  <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                  <node concept="2Sf5sV" id="3V6KUF7IaSK" role="37wK5m" />
                  <node concept="Xl_RD" id="3V6KUF7IaSL" role="37wK5m">
                    <property role="Xl_RC" value="showProposals" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="2S6QgY" id="7PU2AjW0Cml">
    <property role="TrG5h" value="CreateRiskLevels" />
    <property role="2ZfUl0" value="true" />
    <ref role="2ZfgGC" to="rih5:4P1t5ufdlks" resolve="IArqnElement" />
    <node concept="2S6ZIM" id="7PU2AjW0Cmm" role="2ZfVej">
      <node concept="3clFbS" id="7PU2AjW0Cmn" role="2VODD2">
        <node concept="3cpWs6" id="7PU2AjW0Cmo" role="3cqZAp">
          <node concept="Xl_RD" id="7PU2AjW0Cmp" role="3cqZAk">
            <property role="Xl_RC" value="Create Risk Levels…" />
          </node>
        </node>
      </node>
    </node>
    <node concept="2Sbjvc" id="7PU2AjW0Cmq" role="2ZfgGD">
      <node concept="3clFbS" id="7PU2AjW0Cmr" role="2VODD2">
        <node concept="3cpWs8" id="7PU2AjW0Cms" role="3cqZAp">
          <node concept="3cpWsn" id="7PU2AjW0Cmt" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="7PU2AjW0Cmu" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="7PU2AjW0Cmv" role="33vP2m">
              <node concept="2YIFZM" id="7PU2AjW0Cmw" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="7PU2AjW0Cmx" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="7PU2AjW0Cmy" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.actions" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="7PU2AjW0Cmz" role="3cqZAp">
          <node concept="2ZW3vV" id="7PU2AjW0Cm$" role="3clFbw">
            <node concept="37vLTw" id="7PU2AjW0Cm_" role="2ZW6bz">
              <ref role="3cqZAo" node="7PU2AjW0Cmt" resolve="actions" />
            </node>
            <node concept="3uibUv" id="7PU2AjW0CmA" role="2ZW6by">
              <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
            </node>
          </node>
          <node concept="3clFbS" id="7PU2AjW0CmB" role="3clFbx">
            <node concept="3clFbF" id="7PU2AjW0CmC" role="3cqZAp">
              <node concept="2OqwBi" id="7PU2AjW0CmD" role="3clFbG">
                <node concept="1eOMI4" id="7PU2AjW0CmE" role="2Oq$k0">
                  <node concept="10QFUN" id="7PU2AjW0CmF" role="1eOMHV">
                    <node concept="37vLTw" id="7PU2AjW0CmG" role="10QFUP">
                      <ref role="3cqZAo" node="7PU2AjW0Cmt" resolve="actions" />
                    </node>
                    <node concept="3uibUv" id="7PU2AjW0CmH" role="10QFUM">
                      <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="7PU2AjW0CmI" role="2OqNvi">
                  <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                  <node concept="2Sf5sV" id="7PU2AjW0CmJ" role="37wK5m" />
                  <node concept="Xl_RD" id="7PU2AjW0CmK" role="37wK5m">
                    <property role="Xl_RC" value="createRiskLevels" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="2SaL7w" id="7PU2AjW0CmL" role="2ZfVeh">
      <node concept="3clFbS" id="7PU2AjW0CmM" role="2VODD2">
        <node concept="3cpWs8" id="7PU2AjW0CmN" role="3cqZAp">
          <node concept="3cpWsn" id="7PU2AjW0CmO" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="7PU2AjW0CmP" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="7PU2AjW0CmQ" role="33vP2m">
              <node concept="2YIFZM" id="7PU2AjW0CmR" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="7PU2AjW0CmS" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="7PU2AjW0CmT" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.actions" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="7PU2AjW0CmU" role="3cqZAp">
          <node concept="1Wc70l" id="7PU2AjW0CmV" role="3cqZAk">
            <node concept="2ZW3vV" id="7PU2AjW0CmW" role="3uHU7B">
              <node concept="37vLTw" id="7PU2AjW0CmX" role="2ZW6bz">
                <ref role="3cqZAo" node="7PU2AjW0CmO" resolve="actions" />
              </node>
              <node concept="3uibUv" id="7PU2AjW0CmY" role="2ZW6by">
                <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
              </node>
            </node>
            <node concept="3y3z36" id="7PU2AjW0CmZ" role="3uHU7w">
              <node concept="2OqwBi" id="7PU2AjW0Cn0" role="3uHU7B">
                <node concept="1eOMI4" id="7PU2AjW0Cn1" role="2Oq$k0">
                  <node concept="10QFUN" id="7PU2AjW0Cn2" role="1eOMHV">
                    <node concept="37vLTw" id="7PU2AjW0Cn3" role="10QFUP">
                      <ref role="3cqZAo" node="7PU2AjW0CmO" resolve="actions" />
                    </node>
                    <node concept="3uibUv" id="7PU2AjW0Cn4" role="10QFUM">
                      <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="7PU2AjW0Cn5" role="2OqNvi">
                  <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                  <node concept="2Sf5sV" id="7PU2AjW0Cn6" role="37wK5m" />
                  <node concept="Xl_RD" id="7PU2AjW0Cn7" role="37wK5m">
                    <property role="Xl_RC" value="canCreateRiskLevels" />
                  </node>
                </node>
              </node>
              <node concept="10Nm6u" id="7PU2AjW0Cn8" role="3uHU7w" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

