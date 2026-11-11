<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:9fbff999-60ab-4bc8-a2e0-f75eff04fce6(arqn.core.constraints)">
  <persistence version="9" />
  <languages>
    <use id="5dae8159-ab99-46bb-a40d-0cee30ee7018" name="jetbrains.mps.lang.constraints.rules.kinds" version="0" />
    <use id="ea3159bf-f48e-4720-bde2-86dba75f0d34" name="jetbrains.mps.lang.context.defs" version="0" />
    <use id="e51810c5-7308-4642-bcb6-469e61b5dd18" name="jetbrains.mps.lang.constraints.msg.specification" version="0" />
    <use id="134c38d4-e3af-4d9e-b069-1c7df0a4005d" name="jetbrains.mps.lang.constraints.rules.skeleton" version="0" />
    <use id="b3551702-269c-4f05-ba61-58060cef4292" name="jetbrains.mps.lang.rulesAndMessages" version="0" />
    <use id="3f4bc5f5-c6c1-4a28-8b10-c83066ffa4a1" name="jetbrains.mps.lang.constraints" version="6" />
    <use id="13744753-c81f-424a-9c1b-cf8943bf4e86" name="jetbrains.mps.lang.sharedConcepts" version="0" />
    <use id="3ad5badc-1d9c-461c-b7b1-fa2fcd0a0ae7" name="jetbrains.mps.lang.context" version="0" />
    <use id="ad93155d-79b2-4759-b10c-55123e763903" name="jetbrains.mps.lang.messages" version="0" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <devkit ref="00000000-0000-4000-0000-5604ebd4f22c(jetbrains.mps.devkit.aspect.constraints)" />
  </languages>
  <imports>
    <import index="o8zo" ref="r:314576fc-3aee-4386-a0a5-a38348ac317d(jetbrains.mps.scope)" />
    <import index="82uw" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util.function(JDK/)" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
    <import index="33ny" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util(JDK/)" />
    <import index="mhbf" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.model(MPS.OpenAPI/)" />
    <import index="rih5" ref="r:51fbdd66-3e6e-4b27-b9df-8cf503f095fd(arqn.core.structure)" />
    <import index="2k9e" ref="6ed54515-acc8-4d1e-a16c-9fd6cfe951ea/java:jetbrains.mps.smodel.adapter.structure(MPS.Core/)" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="1239714755177" name="jetbrains.mps.baseLanguage.structure.AbstractUnaryNumberOperation" flags="nn" index="2$Kvd9">
        <child id="1239714902950" name="expression" index="2$L3a6" />
      </concept>
      <concept id="1188207840427" name="jetbrains.mps.baseLanguage.structure.AnnotationInstance" flags="nn" index="2AHcQZ">
        <reference id="1188208074048" name="annotation" index="2AI5Lk" />
      </concept>
      <concept id="1188208481402" name="jetbrains.mps.baseLanguage.structure.HasAnnotation" flags="ngI" index="2AJDlI">
        <child id="1188208488637" name="annotation" index="2AJF6D" />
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
      <concept id="1182160077978" name="jetbrains.mps.baseLanguage.structure.AnonymousClassCreator" flags="nn" index="YeOm9">
        <child id="1182160096073" name="cls" index="YeSDq" />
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
        <property id="1176718929932" name="isFinal" index="3TUv4t" />
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="1068498886292" name="jetbrains.mps.baseLanguage.structure.ParameterDeclaration" flags="ir" index="37vLTG" />
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="4269842503726207156" name="jetbrains.mps.baseLanguage.structure.LongLiteral" flags="nn" index="1adDum">
        <property id="4269842503726207157" name="value" index="1adDun" />
      </concept>
      <concept id="1068580123132" name="jetbrains.mps.baseLanguage.structure.BaseMethodDeclaration" flags="ng" index="3clF44">
        <child id="1068580123133" name="returnType" index="3clF45" />
        <child id="1068580123134" name="parameter" index="3clF46" />
        <child id="1068580123135" name="body" index="3clF47" />
      </concept>
      <concept id="1068580123165" name="jetbrains.mps.baseLanguage.structure.InstanceMethodDeclaration" flags="ig" index="3clFb_" />
      <concept id="1068580123152" name="jetbrains.mps.baseLanguage.structure.EqualsExpression" flags="nn" index="3clFbC" />
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068580123137" name="jetbrains.mps.baseLanguage.structure.BooleanConstant" flags="nn" index="3clFbT" />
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
      <concept id="1212685548494" name="jetbrains.mps.baseLanguage.structure.ClassCreator" flags="nn" index="1pGfFk" />
      <concept id="1107461130800" name="jetbrains.mps.baseLanguage.structure.Classifier" flags="ng" index="3pOWGL">
        <child id="5375687026011219971" name="member" index="jymVt" unordered="true" />
      </concept>
      <concept id="1107535904670" name="jetbrains.mps.baseLanguage.structure.ClassifierType" flags="in" index="3uibUv">
        <reference id="1107535924139" name="classifier" index="3uigEE" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
      <concept id="1073239437375" name="jetbrains.mps.baseLanguage.structure.NotEqualsExpression" flags="nn" index="3y3z36" />
      <concept id="1178549954367" name="jetbrains.mps.baseLanguage.structure.IVisible" flags="ngI" index="1B3ioH">
        <child id="1178549979242" name="visibility" index="1B3o_S" />
      </concept>
      <concept id="1163668896201" name="jetbrains.mps.baseLanguage.structure.TernaryOperatorExpression" flags="nn" index="3K4zz7">
        <child id="1163668914799" name="condition" index="3K4Cdx" />
        <child id="1163668922816" name="ifTrue" index="3K4E3e" />
        <child id="1163668934364" name="ifFalse" index="3K4GZi" />
      </concept>
      <concept id="1146644602865" name="jetbrains.mps.baseLanguage.structure.PublicVisibility" flags="nn" index="3Tm1VV" />
      <concept id="1080120340718" name="jetbrains.mps.baseLanguage.structure.AndExpression" flags="nn" index="1Wc70l" />
      <concept id="1170345865475" name="jetbrains.mps.baseLanguage.structure.AnonymousClass" flags="ig" index="1Y3b0j">
        <reference id="1170346070688" name="classifier" index="1Y3XeK" />
      </concept>
      <concept id="8064396509828172209" name="jetbrains.mps.baseLanguage.structure.UnaryMinus" flags="nn" index="1ZRNhn" />
    </language>
    <language id="3f4bc5f5-c6c1-4a28-8b10-c83066ffa4a1" name="jetbrains.mps.lang.constraints">
      <concept id="8966504967485224688" name="jetbrains.mps.lang.constraints.structure.ConstraintFunctionParameter_contextNode" flags="nn" index="2rP1CM" />
      <concept id="5564765827938091039" name="jetbrains.mps.lang.constraints.structure.ConstraintFunction_ReferentSearchScope_Scope" flags="ig" index="3dgokm" />
      <concept id="1213093968558" name="jetbrains.mps.lang.constraints.structure.ConceptConstraints" flags="ng" index="1M2fIO">
        <reference id="1213093996982" name="concept" index="1M2myG" />
        <child id="1213100494875" name="referent" index="1Mr941" />
      </concept>
      <concept id="1148687176410" name="jetbrains.mps.lang.constraints.structure.NodeReferentConstraint" flags="ng" index="1N5Pfh">
        <reference id="1148687202698" name="applicableLink" index="1N5Vy1" />
        <child id="1148687345559" name="searchScopeFactory" index="1N6uqs" />
      </concept>
    </language>
    <language id="f2801650-65d5-424e-bb1b-463a8781b786" name="jetbrains.mps.baseLanguage.javadoc">
      <concept id="2068944020170241612" name="jetbrains.mps.baseLanguage.javadoc.structure.ClassifierDocComment" flags="ng" index="3UR2Jj" />
      <concept id="5085607816302529296" name="jetbrains.mps.baseLanguage.javadoc.structure.IHoldCommentLines" flags="ngI" index="1VezTd">
        <child id="5085607816302529587" name="commentBody" index="1Vez_I" />
      </concept>
    </language>
    <language id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel">
      <concept id="1145404486709" name="jetbrains.mps.lang.smodel.structure.SemanticDowncastExpression" flags="nn" index="2JrnkZ">
        <child id="1145404616321" name="leftExpression" index="2JrQYb" />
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
  <node concept="312cEu" id="6SVrl8zsQuZ">
    <property role="TrG5h" value="CycleFreeScope" />
    <node concept="3Tm1VV" id="6SVrl8zsQv0" role="1B3o_S" />
    <node concept="3UR2Jj" id="6SVrl8zsQvT" role="lGtFl">
      <node concept="1PaTwC" id="6SVrl8zsQvU" role="1Vez_I">
        <node concept="3oM_SD" id="6SVrl8zsQvV" role="1PaTwD">
          <property role="3oM_SC" value="" />
        </node>
      </node>
      <node concept="1PaTwC" id="6SVrl8zsQvW" role="1Vez_I">
        <node concept="3oM_SD" id="6SVrl8zsQvX" role="1PaTwD">
          <property role="3oM_SC" value="Leaves" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQvY" role="1PaTwD">
          <property role="3oM_SC" value="targets" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQvZ" role="1PaTwD">
          <property role="3oM_SC" value="out" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQw0" role="1PaTwD">
          <property role="3oM_SC" value="of" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQw1" role="1PaTwD">
          <property role="3oM_SC" value="completion" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQw2" role="1PaTwD">
          <property role="3oM_SC" value="that" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQw3" role="1PaTwD">
          <property role="3oM_SC" value="would" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQw4" role="1PaTwD">
          <property role="3oM_SC" value="close" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQw5" role="1PaTwD">
          <property role="3oM_SC" value="a" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQw6" role="1PaTwD">
          <property role="3oM_SC" value="cycle" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQw7" role="1PaTwD">
          <property role="3oM_SC" value="of" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQw8" role="1PaTwD">
          <property role="3oM_SC" value="attack" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQw9" role="1PaTwD">
          <property role="3oM_SC" value="steps," />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwa" role="1PaTwD">
          <property role="3oM_SC" value="threat" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwb" role="1PaTwD">
          <property role="3oM_SC" value="scenarios" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwc" role="1PaTwD">
          <property role="3oM_SC" value="and" />
        </node>
      </node>
      <node concept="1PaTwC" id="6SVrl8zsQwd" role="1Vez_I">
        <node concept="3oM_SD" id="6SVrl8zsQwe" role="1PaTwD">
          <property role="3oM_SC" value="controls." />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwf" role="1PaTwD">
          <property role="3oM_SC" value="The" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwg" role="1PaTwD">
          <property role="3oM_SC" value="arqn" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwh" role="1PaTwD">
          <property role="3oM_SC" value="plugin" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwi" role="1PaTwD">
          <property role="3oM_SC" value="decides" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwj" role="1PaTwD">
          <property role="3oM_SC" value="(language" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwk" role="1PaTwD">
          <property role="3oM_SC" value="design" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwl" role="1PaTwD">
          <property role="3oM_SC" value="§8a);" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwm" role="1PaTwD">
          <property role="3oM_SC" value="without" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwn" role="1PaTwD">
          <property role="3oM_SC" value="it" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwo" role="1PaTwD">
          <property role="3oM_SC" value="the" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwp" role="1PaTwD">
          <property role="3oM_SC" value="scope" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwq" role="1PaTwD">
          <property role="3oM_SC" value="is" />
        </node>
        <node concept="3oM_SD" id="6SVrl8zsQwr" role="1PaTwD">
          <property role="3oM_SC" value="unchanged." />
        </node>
      </node>
    </node>
    <node concept="2YIFZL" id="6SVrl8zsQv1" role="jymVt">
      <property role="TrG5h" value="of" />
      <node concept="37vLTG" id="6SVrl8zsQv2" role="3clF46">
        <property role="TrG5h" value="scope" />
        <node concept="3uibUv" id="6SVrl8zsQv3" role="1tU5fm">
          <ref role="3uigEE" to="o8zo:3fifI_xCtN$" resolve="Scope" />
        </node>
      </node>
      <node concept="37vLTG" id="6SVrl8zsQv4" role="3clF46">
        <property role="TrG5h" value="contextNode" />
        <property role="3TUv4t" value="true" />
        <node concept="3uibUv" id="6SVrl8zsQv5" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="6SVrl8zsQv6" role="3clF47">
        <node concept="3cpWs8" id="6SVrl8zsQv8" role="3cqZAp">
          <node concept="3cpWsn" id="6SVrl8zsQv7" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="values" />
            <node concept="3uibUv" id="6SVrl8zsQv9" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
            </node>
            <node concept="2OqwBi" id="6SVrl8zt2r2" role="33vP2m">
              <node concept="2YIFZM" id="6SVrl8zt0Hi" role="2Oq$k0">
                <ref role="1Pybhc" to="wyt6:~System" resolve="System" />
                <ref role="37wK5l" to="wyt6:~System.getProperties()" resolve="getProperties" />
              </node>
              <node concept="liA8E" id="6SVrl8zt2r3" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Properties.get(java.lang.Object)" resolve="get" />
                <node concept="Xl_RD" id="6SVrl8zt2r4" role="37wK5m">
                  <property role="Xl_RC" value="arqn.editor.values" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="6SVrl8zsQvd" role="3cqZAp">
          <node concept="3fqX7Q" id="6SVrl8zsQve" role="3clFbw">
            <node concept="1eOMI4" id="6SVrl8zsQvi" role="3fr31v">
              <node concept="2ZW3vV" id="6SVrl8zsQvh" role="1eOMHV">
                <node concept="37vLTw" id="6SVrl8zsQvf" role="2ZW6bz">
                  <ref role="3cqZAo" node="6SVrl8zsQv7" resolve="values" />
                </node>
                <node concept="3uibUv" id="6SVrl8zsQvg" role="2ZW6by">
                  <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="6SVrl8zsQvk" role="3clFbx">
            <node concept="3cpWs6" id="6SVrl8zsQvl" role="3cqZAp">
              <node concept="37vLTw" id="6SVrl8zsQvm" role="3cqZAk">
                <ref role="3cqZAo" node="6SVrl8zsQv2" resolve="scope" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="6SVrl8zsQvn" role="3cqZAp">
          <node concept="2ShNRf" id="6SVrl8zsQvo" role="3cqZAk">
            <node concept="YeOm9" id="6SVrl8zsQvp" role="2ShVmc">
              <node concept="1Y3b0j" id="6SVrl8zsQvq" role="YeSDq">
                <ref role="1Y3XeK" to="o8zo:3rV3sBXetA0" resolve="FilteringScope" />
                <ref role="37wK5l" to="o8zo:3rV3sBXetA2" resolve="FilteringScope" />
                <node concept="3clFb_" id="6SVrl8zsQvr" role="jymVt">
                  <property role="TrG5h" value="isExcluded" />
                  <node concept="2AHcQZ" id="6SVrl8zsQvs" role="2AJF6D">
                    <ref role="2AI5Lk" to="wyt6:~Override" resolve="Override" />
                  </node>
                  <node concept="37vLTG" id="6SVrl8zsQvt" role="3clF46">
                    <property role="TrG5h" value="node" />
                    <node concept="3uibUv" id="6SVrl8zsQvu" role="1tU5fm">
                      <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
                    </node>
                  </node>
                  <node concept="3clFbS" id="6SVrl8zsQvv" role="3clF47">
                    <node concept="3cpWs8" id="6SVrl8zsQvx" role="3cqZAp">
                      <node concept="3cpWsn" id="6SVrl8zsQvw" role="3cpWs9">
                        <property role="TrG5h" value="name" />
                        <node concept="3uibUv" id="6SVrl8zsQvy" role="1tU5fm">
                          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                        </node>
                        <node concept="3K4zz7" id="9OgRTIqThQ" role="33vP2m">
                          <node concept="3clFbC" id="9OgRTIqThL" role="3K4Cdx">
                            <node concept="37vLTw" id="9OgRTIqThM" role="3uHU7B">
                              <ref role="3cqZAo" node="6SVrl8zsQvt" resolve="node" />
                            </node>
                            <node concept="10Nm6u" id="9OgRTIqThN" role="3uHU7w" />
                          </node>
                          <node concept="10Nm6u" id="9OgRTIqThO" role="3K4E3e" />
                          <node concept="2OqwBi" id="9OgRTIqTi_" role="3K4GZi">
                            <node concept="37vLTw" id="9OgRTIqTiq" role="2Oq$k0">
                              <ref role="3cqZAo" node="6SVrl8zsQvt" resolve="node" />
                            </node>
                            <node concept="liA8E" id="9OgRTIqTiA" role="2OqNvi">
                              <ref role="37wK5l" to="mhbf:~SNode.getName()" resolve="getName" />
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="3cpWs6" id="6SVrl8zsQv$" role="3cqZAp">
                      <node concept="1Wc70l" id="6SVrl8zsQv_" role="3cqZAk">
                        <node concept="3y3z36" id="6SVrl8zsQvA" role="3uHU7B">
                          <node concept="37vLTw" id="6SVrl8zsQvB" role="3uHU7B">
                            <ref role="3cqZAo" node="6SVrl8zsQvw" resolve="name" />
                          </node>
                          <node concept="10Nm6u" id="6SVrl8zsQvC" role="3uHU7w" />
                        </node>
                        <node concept="3y3z36" id="6SVrl8zsQvD" role="3uHU7w">
                          <node concept="2OqwBi" id="6SVrl8zt0I4" role="3uHU7B">
                            <node concept="1eOMI4" id="6SVrl8zsQvI" role="2Oq$k0">
                              <node concept="10QFUN" id="6SVrl8zsQvF" role="1eOMHV">
                                <node concept="37vLTw" id="6SVrl8zsQvG" role="10QFUP">
                                  <ref role="3cqZAo" node="6SVrl8zsQv7" resolve="values" />
                                </node>
                                <node concept="3uibUv" id="6SVrl8zsQvH" role="10QFUM">
                                  <ref role="3uigEE" to="82uw:~BiFunction" resolve="BiFunction" />
                                </node>
                              </node>
                            </node>
                            <node concept="liA8E" id="6SVrl8zt0I5" role="2OqNvi">
                              <ref role="37wK5l" to="82uw:~BiFunction.apply(java.lang.Object,java.lang.Object)" resolve="apply" />
                              <node concept="37vLTw" id="6SVrl8zt0I6" role="37wK5m">
                                <ref role="3cqZAo" node="6SVrl8zsQv4" resolve="contextNode" />
                              </node>
                              <node concept="3cpWs3" id="6SVrl8zt0IB" role="37wK5m">
                                <node concept="Xl_RD" id="6SVrl8zt0IC" role="3uHU7B">
                                  <property role="Xl_RC" value="cycleIf:" />
                                </node>
                                <node concept="37vLTw" id="6SVrl8zt0ID" role="3uHU7w">
                                  <ref role="3cqZAo" node="6SVrl8zsQvw" resolve="name" />
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="10Nm6u" id="6SVrl8zsQvN" role="3uHU7w" />
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3Tm1VV" id="6SVrl8zsQvO" role="1B3o_S" />
                  <node concept="10P_77" id="6SVrl8zsQvP" role="3clF45" />
                </node>
                <node concept="37vLTw" id="6SVrl8zsQvQ" role="37wK5m">
                  <ref role="3cqZAo" node="6SVrl8zsQv2" resolve="scope" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="6SVrl8zsQvR" role="1B3o_S" />
      <node concept="3uibUv" id="6SVrl8zsQvS" role="3clF45">
        <ref role="3uigEE" to="o8zo:3fifI_xCtN$" resolve="Scope" />
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="6SVrl8zt3Rl">
    <ref role="1M2myG" to="rih5:4P1t5ufdljT" resolve="AttackStepRef" />
    <node concept="1N5Pfh" id="6SVrl8zt3Rm" role="1Mr941">
      <ref role="1N5Vy1" to="rih5:4P1t5ufdll4" resolve="target" />
      <node concept="3dgokm" id="6SVrl8zt3Rn" role="1N6uqs">
        <node concept="3clFbS" id="6SVrl8zt3Ro" role="2VODD2">
          <node concept="3cpWs6" id="6SVrl8zt4fX" role="3cqZAp">
            <node concept="2YIFZM" id="6SVrl8zt4gR" role="3cqZAk">
              <ref role="1Pybhc" node="6SVrl8zsQuZ" resolve="CycleFreeScope" />
              <ref role="37wK5l" node="6SVrl8zsQv1" resolve="of" />
              <node concept="2ShNRf" id="6SVrl8zt4h6" role="37wK5m">
                <node concept="1pGfFk" id="6SVrl8zt4iR" role="2ShVmc">
                  <ref role="37wK5l" to="o8zo:4k9eBec$QVW" resolve="ModelPlusImportedScope" />
                  <node concept="2OqwBi" id="6SVrl8zt4iS" role="37wK5m">
                    <node concept="2JrnkZ" id="6SVrl8zt4iT" role="2Oq$k0">
                      <node concept="2rP1CM" id="6SVrl8zt4iU" role="2JrQYb" />
                    </node>
                    <node concept="liA8E" id="6SVrl8zt4iV" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getModel()" resolve="getModel" />
                    </node>
                  </node>
                  <node concept="3clFbT" id="6SVrl8zt4iW" role="37wK5m" />
                  <node concept="2YIFZM" id="6SVrl8zt7A2" role="37wK5m">
                    <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
                    <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getInterfaceConcept(long,long,long,java.lang.String)" resolve="getInterfaceConcept" />
                    <node concept="1ZRNhn" id="6SVrl8zt7A3" role="37wK5m">
                      <node concept="1adDum" id="6SVrl8zt7A4" role="2$L3a6">
                        <property role="1adDun" value="7510566157944403241L" />
                      </node>
                    </node>
                    <node concept="1ZRNhn" id="6SVrl8zt7A5" role="37wK5m">
                      <node concept="1adDum" id="6SVrl8zt7A6" role="2$L3a6">
                        <property role="1adDun" value="5459137960054968729L" />
                      </node>
                    </node>
                    <node concept="1adDum" id="6SVrl8zt7A7" role="37wK5m">
                      <property role="1adDun" value="5566858533820257571L" />
                    </node>
                    <node concept="Xl_RD" id="6SVrl8zt7A8" role="37wK5m">
                      <property role="Xl_RC" value="arqn.core.structure.IAttackLeaf" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="2rP1CM" id="6SVrl8zt4h5" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="46nwAflG9rS">
    <ref role="1M2myG" to="rih5:4P1t5ufdljI" resolve="ControlRef" />
    <node concept="1N5Pfh" id="46nwAflG9rT" role="1Mr941">
      <ref role="1N5Vy1" to="rih5:4P1t5ufdlkE" resolve="target" />
      <node concept="3dgokm" id="46nwAflG9rU" role="1N6uqs">
        <node concept="3clFbS" id="46nwAflG9rV" role="2VODD2">
          <node concept="3cpWs6" id="46nwAflG9rW" role="3cqZAp">
            <node concept="2YIFZM" id="46nwAflG9rX" role="3cqZAk">
              <ref role="1Pybhc" node="6SVrl8zsQuZ" resolve="CycleFreeScope" />
              <ref role="37wK5l" node="6SVrl8zsQv1" resolve="of" />
              <node concept="2ShNRf" id="46nwAflG9rY" role="37wK5m">
                <node concept="1pGfFk" id="46nwAflG9rZ" role="2ShVmc">
                  <ref role="37wK5l" to="o8zo:4k9eBec$QVW" resolve="ModelPlusImportedScope" />
                  <node concept="2OqwBi" id="46nwAflG9s0" role="37wK5m">
                    <node concept="2JrnkZ" id="46nwAflG9s1" role="2Oq$k0">
                      <node concept="2rP1CM" id="46nwAflG9s2" role="2JrQYb" />
                    </node>
                    <node concept="liA8E" id="46nwAflG9s3" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getModel()" resolve="getModel" />
                    </node>
                  </node>
                  <node concept="3clFbT" id="46nwAflG9s4" role="37wK5m" />
                  <node concept="2YIFZM" id="46nwAflG9s5" role="37wK5m">
                    <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
                    <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getConcept(long,long,long,java.lang.String)" resolve="getConcept" />
                    <node concept="1ZRNhn" id="46nwAflG9s6" role="37wK5m">
                      <node concept="1adDum" id="46nwAflG9s7" role="2$L3a6">
                        <property role="1adDun" value="7510566157944403241L" />
                      </node>
                    </node>
                    <node concept="1ZRNhn" id="46nwAflG9s8" role="37wK5m">
                      <node concept="1adDum" id="46nwAflG9s9" role="2$L3a6">
                        <property role="1adDun" value="5459137960054968729L" />
                      </node>
                    </node>
                    <node concept="1adDum" id="46nwAflG9sa" role="37wK5m">
                      <property role="1adDun" value="5566858533820257531L" />
                    </node>
                    <node concept="Xl_RD" id="46nwAflG9sb" role="37wK5m">
                      <property role="Xl_RC" value="arqn.core.structure.Control" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="2rP1CM" id="46nwAflG9sc" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="46nwAflG9sf">
    <ref role="1M2myG" to="rih5:1UaPSoZEfMj" resolve="ThreatRef" />
    <node concept="1N5Pfh" id="46nwAflG9sg" role="1Mr941">
      <ref role="1N5Vy1" to="rih5:1UaPSoZEfMm" resolve="target" />
      <node concept="3dgokm" id="46nwAflG9sh" role="1N6uqs">
        <node concept="3clFbS" id="46nwAflG9si" role="2VODD2">
          <node concept="3cpWs6" id="46nwAflG9sj" role="3cqZAp">
            <node concept="2YIFZM" id="46nwAflG9sk" role="3cqZAk">
              <ref role="1Pybhc" node="6SVrl8zsQuZ" resolve="CycleFreeScope" />
              <ref role="37wK5l" node="6SVrl8zsQv1" resolve="of" />
              <node concept="2ShNRf" id="46nwAflG9sl" role="37wK5m">
                <node concept="1pGfFk" id="46nwAflG9sm" role="2ShVmc">
                  <ref role="37wK5l" to="o8zo:4k9eBec$QVW" resolve="ModelPlusImportedScope" />
                  <node concept="2OqwBi" id="46nwAflG9sn" role="37wK5m">
                    <node concept="2JrnkZ" id="46nwAflG9so" role="2Oq$k0">
                      <node concept="2rP1CM" id="46nwAflG9sp" role="2JrQYb" />
                    </node>
                    <node concept="liA8E" id="46nwAflG9sq" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getModel()" resolve="getModel" />
                    </node>
                  </node>
                  <node concept="3clFbT" id="46nwAflG9sr" role="37wK5m" />
                  <node concept="2YIFZM" id="46nwAflG9ss" role="37wK5m">
                    <ref role="1Pybhc" to="2k9e:~MetaAdapterFactory" resolve="MetaAdapterFactory" />
                    <ref role="37wK5l" to="2k9e:~MetaAdapterFactory.getInterfaceConcept(long,long,long,java.lang.String)" resolve="getInterfaceConcept" />
                    <node concept="1ZRNhn" id="46nwAflG9st" role="37wK5m">
                      <node concept="1adDum" id="46nwAflG9su" role="2$L3a6">
                        <property role="1adDun" value="7510566157944403241L" />
                      </node>
                    </node>
                    <node concept="1ZRNhn" id="46nwAflG9sv" role="37wK5m">
                      <node concept="1adDum" id="46nwAflG9sw" role="2$L3a6">
                        <property role="1adDun" value="5459137960054968729L" />
                      </node>
                    </node>
                    <node concept="1adDum" id="46nwAflG9sx" role="37wK5m">
                      <property role="1adDun" value="5566858533820257569L" />
                    </node>
                    <node concept="Xl_RD" id="46nwAflG9sy" role="37wK5m">
                      <property role="Xl_RC" value="arqn.core.structure.IThreat" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="2rP1CM" id="46nwAflG9sz" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

