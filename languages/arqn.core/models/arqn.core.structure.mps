<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:51fbdd66-3e6e-4b27-b9df-8cf503f095fd(arqn.core.structure)">
  <persistence version="9" />
  <languages>
    <use id="c72da2b9-7cce-4447-8389-f407dc1158b7" name="jetbrains.mps.lang.structure" version="9" />
    <devkit ref="78434eb8-b0e5-444b-850d-e7c4ad2da9ab(jetbrains.mps.devkit.aspect.structure)" />
  </languages>
  <imports>
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" />
  </imports>
  <registry>
    <language id="c72da2b9-7cce-4447-8389-f407dc1158b7" name="jetbrains.mps.lang.structure">
      <concept id="3348158742936976480" name="jetbrains.mps.lang.structure.structure.EnumerationMemberDeclaration" flags="ng" index="25R33">
        <property id="1421157252384165432" name="memberId" index="3tVfz5" />
        <property id="672037151186491528" name="presentation" index="1L1pqM" />
      </concept>
      <concept id="3348158742936976479" name="jetbrains.mps.lang.structure.structure.EnumerationDeclaration" flags="ng" index="25R3W">
        <reference id="1075010451642646892" name="defaultMember" index="1H5jkz" />
        <child id="3348158742936976577" name="members" index="25R1y" />
      </concept>
      <concept id="1082978164218" name="jetbrains.mps.lang.structure.structure.DataTypeDeclaration" flags="ng" index="AxPO6">
        <property id="7791109065626895363" name="datatypeId" index="3F6X1D" />
      </concept>
      <concept id="1082978499127" name="jetbrains.mps.lang.structure.structure.ConstrainedDataTypeDeclaration" flags="ng" index="Az7Fb">
        <property id="1083066089218" name="constraint" index="FLfZY" />
      </concept>
      <concept id="1169125787135" name="jetbrains.mps.lang.structure.structure.AbstractConceptDeclaration" flags="ig" index="PkWjJ">
        <property id="6714410169261853888" name="conceptId" index="EcuMT" />
        <property id="4628067390765907488" name="conceptShortDescription" index="R4oN_" />
        <property id="4628067390765956802" name="abstract" index="R5$K7" />
        <property id="5092175715804935370" name="conceptAlias" index="34LRSv" />
        <child id="1071489727083" name="linkDeclaration" index="1TKVEi" />
        <child id="1071489727084" name="propertyDeclaration" index="1TKVEl" />
      </concept>
      <concept id="1169125989551" name="jetbrains.mps.lang.structure.structure.InterfaceConceptDeclaration" flags="ig" index="PlHQZ">
        <child id="1169127546356" name="extends" index="PrDN$" />
      </concept>
      <concept id="1169127622168" name="jetbrains.mps.lang.structure.structure.InterfaceConceptReference" flags="ig" index="PrWs8">
        <reference id="1169127628841" name="intfc" index="PrY4T" />
      </concept>
      <concept id="1071489090640" name="jetbrains.mps.lang.structure.structure.ConceptDeclaration" flags="ig" index="1TIwiD">
        <property id="1096454100552" name="rootable" index="19KtqR" />
        <reference id="1071489389519" name="extends" index="1TJDcQ" />
        <child id="1169129564478" name="implements" index="PzmwI" />
      </concept>
      <concept id="1071489288299" name="jetbrains.mps.lang.structure.structure.PropertyDeclaration" flags="ig" index="1TJgyi">
        <property id="241647608299431129" name="propertyId" index="IQ2nx" />
        <reference id="1082985295845" name="dataType" index="AX2Wp" />
      </concept>
      <concept id="1071489288298" name="jetbrains.mps.lang.structure.structure.LinkDeclaration" flags="ig" index="1TJgyj">
        <property id="1071599776563" name="role" index="20kJfa" />
        <property id="1071599893252" name="sourceCardinality" index="20lbJX" />
        <property id="1071599937831" name="metaClass" index="20lmBu" />
        <property id="241647608299431140" name="linkId" index="IQ2ns" />
        <reference id="1071599976176" name="target" index="20lvS9" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <property id="1156234966388" name="shortDescription" index="OYnhT" />
        <property id="1193676396447" name="virtualPackage" index="3GE5qa" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="Az7Fb" id="4P1t5ufdljp">
    <property role="3F6X1D" value="5566858533820257497" />
    <property role="TrG5h" value="text" />
    <property role="FLfZY" value="(?s).*" />
    <property role="OYnhT" value="Markdown text (descriptions, rationales); always written as a YAML block scalar" />
    <property role="3GE5qa" value="base" />
  </node>
  <node concept="Az7Fb" id="4P1t5ufdljq">
    <property role="3F6X1D" value="5566858533820257498" />
    <property role="TrG5h" value="date" />
    <property role="FLfZY" value="[0-9]{4}-[0-9]{2}-[0-9]{2}" />
    <property role="OYnhT" value="ISO date (YYYY-MM-DD)" />
    <property role="3GE5qa" value="base" />
  </node>
  <node concept="25R3W" id="4P1t5ufdljy">
    <property role="3F6X1D" value="5566858533820257506" />
    <property role="TrG5h" value="Combination" />
    <node concept="25R33" id="4P1t5ufdlj$" role="25R1y">
      <property role="3tVfz5" value="587380566401776636" />
      <property role="TrG5h" value="AnyOf" />
      <property role="1L1pqM" value="AnyOf" />
    </node>
    <node concept="25R33" id="4P1t5ufdlj_" role="25R1y">
      <property role="3tVfz5" value="1549025040585699637" />
      <property role="TrG5h" value="AllOf" />
      <property role="1L1pqM" value="AllOf" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljC">
    <property role="EcuMT" value="5566858533820257512" />
    <property role="TrG5h" value="AssetRef" />
    <property role="R4oN_" value="Reference to an asset" />
    <property role="3GE5qa" value="refs" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlk$" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257572" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkw" resolve="IAsset" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljD">
    <property role="EcuMT" value="5566858533820257513" />
    <property role="TrG5h" value="DataRef" />
    <property role="R4oN_" value="Reference to data" />
    <property role="3GE5qa" value="refs" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlk_" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257573" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljK" resolve="Data" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljE">
    <property role="EcuMT" value="5566858533820257514" />
    <property role="TrG5h" value="FunctionRef" />
    <property role="R4oN_" value="Reference to a function" />
    <property role="3GE5qa" value="refs" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlkA" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257574" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljL" resolve="Function" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljF">
    <property role="EcuMT" value="5566858533820257515" />
    <property role="TrG5h" value="ConsequenceRef" />
    <property role="R4oN_" value="Reference to a damage scenario" />
    <property role="3GE5qa" value="refs" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlkB" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257575" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljO" resolve="Consequence" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljG">
    <property role="EcuMT" value="5566858533820257516" />
    <property role="TrG5h" value="RiskRef" />
    <property role="R4oN_" value="Reference to a risk" />
    <property role="3GE5qa" value="refs" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlkC" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257576" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljW" resolve="Risk" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljH">
    <property role="EcuMT" value="5566858533820257517" />
    <property role="TrG5h" value="RequirementRef" />
    <property role="R4oN_" value="Reference to a requirement" />
    <property role="3GE5qa" value="refs" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlkD" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257577" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljZ" resolve="Requirement" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljI">
    <property role="EcuMT" value="5566858533820257518" />
    <property role="TrG5h" value="ControlRef" />
    <property role="R4oN_" value="Reference to a control" />
    <property role="3GE5qa" value="refs" />
    <ref role="1TJDcQ" node="5lPV9Aggsdo" resolve="MitigationNode" />
    <node concept="1TJgyj" id="4P1t5ufdlkE" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257578" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljV" resolve="Control" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljJ">
    <property role="EcuMT" value="5566858533820257519" />
    <property role="TrG5h" value="Component" />
    <property role="34LRSv" value="component" />
    <property role="R4oN_" value="Component of the item" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="item" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="4P1t5ufdlkF" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlkG" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkw" resolve="IAsset" />
    </node>
    <node concept="1TJgyj" id="3NVqU100EtH" role="1TKVEi">
      <property role="IQ2ns" value="4394224197442905965" />
      <property role="20kJfa" value="partOf" />
      <ref role="20lvS9" node="4P1t5ufdljJ" resolve="Component" />
    </node>
    <node concept="1TJgyj" id="3NVqU100EtK" role="1TKVEi">
      <property role="IQ2ns" value="4394224197442905968" />
      <property role="20kJfa" value="stores" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljD" resolve="DataRef" />
    </node>
    <node concept="1TJgyj" id="3V6KUF7DBod" role="1TKVEi">
      <property role="IQ2ns" value="4523518014001673741" />
      <property role="20kJfa" value="runsOn" />
      <ref role="20lvS9" node="4P1t5ufdljJ" resolve="Component" />
    </node>
    <node concept="PrWs8" id="tmbqnt023k" role="PzmwI">
      <ref role="PrY4T" node="tmbqnt023f" resolve="IComponentPart" />
    </node>
    <node concept="1TJgyj" id="tmbqnt023n" role="1TKVEi">
      <property role="IQ2ns" value="528660196663238871" />
      <property role="20kJfa" value="instanceOf" />
      <ref role="20lvS9" node="4P1t5ufdljJ" resolve="Component" />
    </node>
    <node concept="1TJgyj" id="tmbqnt023q" role="1TKVEi">
      <property role="IQ2ns" value="528660196663238874" />
      <property role="20kJfa" value="parts" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="tmbqnt023f" resolve="IComponentPart" />
    </node>
    <node concept="1TJgyj" id="3V43oOQJVDB" role="1TKVEi">
      <property role="IQ2ns" value="4522754825946905191" />
      <property role="20kJfa" value="type" />
      <ref role="20lvS9" node="3V43oOQJVDu" resolve="ComponentType" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljK">
    <property role="EcuMT" value="5566858533820257520" />
    <property role="TrG5h" value="Data" />
    <property role="34LRSv" value="data" />
    <property role="R4oN_" value="Data handled by the item" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="item" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlkH" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257581" />
      <property role="20kJfa" value="functions" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljE" resolve="FunctionRef" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlkI" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlkJ" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkw" resolve="IAsset" />
    </node>
    <node concept="1TJgyj" id="3NVqU100EtN" role="1TKVEi">
      <property role="IQ2ns" value="4394224197442905971" />
      <property role="20kJfa" value="instanceOf" />
      <ref role="20lvS9" node="4P1t5ufdljK" resolve="Data" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljL">
    <property role="EcuMT" value="5566858533820257521" />
    <property role="TrG5h" value="Function" />
    <property role="34LRSv" value="function" />
    <property role="R4oN_" value="Function of the item" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="item" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="4P1t5ufdlkK" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlkL" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkw" resolve="IAsset" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljM">
    <property role="EcuMT" value="5566858533820257522" />
    <property role="TrG5h" value="Channel" />
    <property role="34LRSv" value="channel" />
    <property role="R4oN_" value="Communication channel" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="item" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlkM" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257586" />
      <property role="20kJfa" value="dataFlows" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljN" resolve="DataFlow" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlkN" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
    <node concept="PrWs8" id="4P1t5ufd$TH" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkw" resolve="IAsset" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljN">
    <property role="EcuMT" value="5566858533820257523" />
    <property role="TrG5h" value="DataFlow" />
    <property role="34LRSv" value="data flow" />
    <property role="R4oN_" value="Data flow between two components over a channel" />
    <property role="3GE5qa" value="item" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlkO" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257588" />
      <property role="20kJfa" value="transfers" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljD" resolve="DataRef" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlkP" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257589" />
      <property role="20kJfa" value="functions" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljE" resolve="FunctionRef" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlkQ" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257590" />
      <property role="20kJfa" value="source" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljJ" resolve="Component" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlkR" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257591" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljJ" resolve="Component" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlkS" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkw" resolve="IAsset" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljO">
    <property role="EcuMT" value="5566858533820257524" />
    <property role="TrG5h" value="Consequence" />
    <property role="34LRSv" value="consequence" />
    <property role="R4oN_" value="What may happen to the stakeholders, rated in the methodology's impact classes (damage scenario in ISO/SAE 21434)" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="consequence" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlkT" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257593" />
      <property role="20kJfa" value="concerns" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljP" resolve="Concern" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlkU" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257594" />
      <property role="20kJfa" value="impact" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljQ" resolve="ImpactRating" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlkV" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljP">
    <property role="EcuMT" value="5566858533820257525" />
    <property role="TrG5h" value="Concern" />
    <property role="R4oN_" value="Security property of an asset a damage scenario concerns" />
    <property role="3GE5qa" value="damage" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlkW" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257596" />
      <property role="20kJfa" value="property" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkc" resolve="SecurityProperty" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlkX" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257597" />
      <property role="20kJfa" value="asset" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkw" resolve="IAsset" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljQ">
    <property role="EcuMT" value="5566858533820257526" />
    <property role="TrG5h" value="ImpactRating" />
    <property role="R4oN_" value="Impact level per impact class" />
    <property role="3GE5qa" value="damage" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlkY" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257598" />
      <property role="20kJfa" value="impactClass" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlk1" resolve="ImpactClass" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlkZ" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257599" />
      <property role="20kJfa" value="level" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlk2" resolve="ImpactLevel" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdll0" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkv" resolve="IKeyed" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljR">
    <property role="EcuMT" value="5566858533820257527" />
    <property role="TrG5h" value="FactorRating" />
    <property role="R4oN_" value="Level per likelihood factor" />
    <property role="3GE5qa" value="attack" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdll1" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257601" />
      <property role="20kJfa" value="factor" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlk5" resolve="LikelihoodFactor" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdll2" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257602" />
      <property role="20kJfa" value="level" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlk6" resolve="LikelihoodFactorLevel" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdll3" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkv" resolve="IKeyed" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljS">
    <property role="EcuMT" value="5566858533820257528" />
    <property role="TrG5h" value="AttackTreeNode" />
    <property role="R4oN_" value="Node of an attack tree" />
    <property role="R5$K7" value="true" />
    <property role="3GE5qa" value="attack" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljT">
    <property role="EcuMT" value="5566858533820257529" />
    <property role="TrG5h" value="AttackStepRef" />
    <property role="R4oN_" value="Reference to an attack step in an attack tree" />
    <property role="3GE5qa" value="attack" />
    <ref role="1TJDcQ" node="4P1t5ufdljS" resolve="AttackTreeNode" />
    <node concept="1TJgyj" id="4P1t5ufdll4" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257604" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkz" resolve="IAttackLeaf" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljU">
    <property role="EcuMT" value="5566858533820257530" />
    <property role="TrG5h" value="Propagation" />
    <property role="R4oN_" value="Combines attack tree nodes with a propagation operation" />
    <property role="3GE5qa" value="attack" />
    <property role="34LRSv" value="and / or" />
    <ref role="1TJDcQ" node="4P1t5ufdljS" resolve="AttackTreeNode" />
    <node concept="1TJgyj" id="4P1t5ufdll5" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257605" />
      <property role="20kJfa" value="nodes" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4P1t5ufdljS" resolve="AttackTreeNode" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdll6" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257606" />
      <property role="20kJfa" value="operation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlke" resolve="PropagationOperation" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdll7" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkv" resolve="IKeyed" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljV">
    <property role="EcuMT" value="5566858533820257531" />
    <property role="TrG5h" value="Control" />
    <property role="34LRSv" value="control" />
    <property role="R4oN_" value="Security control, with the effort to break it" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="treatment" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="4P1t5ufdllb" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
    <node concept="1TJgyj" id="6vMimNYjOBG" role="1TKVEi">
      <property role="IQ2ns" value="7490129862742460908" />
      <property role="20kJfa" value="controlClass" />
      <ref role="20lvS9" node="6vMimNYjOBy" resolve="ControlClass" />
    </node>
    <node concept="1TJgyj" id="1UaPSoZEfMn" role="1TKVEi">
      <property role="IQ2ns" value="2200808339517537431" />
      <property role="20kJfa" value="feasibility" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljR" resolve="FactorRating" />
    </node>
    <node concept="1TJgyj" id="1UaPSoZEfM_" role="1TKVEi">
      <property role="IQ2ns" value="2200808339517537445" />
      <property role="20kJfa" value="threatenedBy" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="1UaPSoZEfMj" resolve="ThreatRef" />
    </node>
    <node concept="1TJgyj" id="1UaPSoZEfMF" role="1TKVEi">
      <property role="IQ2ns" value="2200808339517537451" />
      <property role="20kJfa" value="limitsImpact" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="1UaPSoZEfMl" resolve="ImpactLimit" />
    </node>
    <node concept="PrWs8" id="1UaPSoZEfMM" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlky" resolve="IFeasibilityRated" />
    </node>
    <node concept="1TJgyi" id="1nk9htSGtHm" role="1TKVEl">
      <property role="IQ2nx" value="1572922952598543190" />
      <property role="TrG5h" value="status" />
      <ref role="AX2Wp" node="1nk9htSGtHg" resolve="ControlStatus" />
    </node>
    <node concept="1TJgyj" id="3cLIQyvdgOX" role="1TKVEi">
      <property role="IQ2ns" value="3688935627815193917" />
      <property role="20kJfa" value="limitsLikelihood" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="3cLIQyvdgOR" resolve="LikelihoodLimit" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljW">
    <property role="EcuMT" value="5566858533820257532" />
    <property role="TrG5h" value="Risk" />
    <property role="34LRSv" value="risk" />
    <property role="R4oN_" value="Risk of a threat and its treatment" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="treatment" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlld" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257613" />
      <property role="20kJfa" value="treatment" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="4P1t5ufdljX" resolve="Treatment" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlle" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257614" />
      <property role="20kJfa" value="scenario" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkx" resolve="IThreat" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllf" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljX">
    <property role="EcuMT" value="5566858533820257533" />
    <property role="TrG5h" value="Treatment" />
    <property role="R4oN_" value="Treatment decision of a risk" />
    <property role="3GE5qa" value="treatment" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="4P1t5ufdllg" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257616" />
      <property role="TrG5h" value="rationale" />
      <ref role="AX2Wp" node="4P1t5ufdljp" resolve="text" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdllh" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257617" />
      <property role="20kJfa" value="decision" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="yTHU0vUOyj" resolve="ITreatmentOption" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljY">
    <property role="EcuMT" value="5566858533820257534" />
    <property role="TrG5h" value="Goal" />
    <property role="34LRSv" value="goal" />
    <property role="R4oN_" value="Cybersecurity goal" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="treatment" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlli" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257618" />
      <property role="20kJfa" value="risks" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljG" resolve="RiskRef" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdllj" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257619" />
      <property role="20kJfa" value="requirements" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljH" resolve="RequirementRef" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllk" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdljZ">
    <property role="EcuMT" value="5566858533820257535" />
    <property role="TrG5h" value="Requirement" />
    <property role="34LRSv" value="requirement" />
    <property role="R4oN_" value="Cybersecurity requirement" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="treatment" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlll" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257621" />
      <property role="20kJfa" value="controls" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljI" resolve="ControlRef" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllm" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlk0">
    <property role="EcuMT" value="5566858533820257536" />
    <property role="TrG5h" value="Claim" />
    <property role="34LRSv" value="claim" />
    <property role="R4oN_" value="Cybersecurity claim" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="treatment" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlln" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257623" />
      <property role="20kJfa" value="risks" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljG" resolve="RiskRef" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllo" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlk1">
    <property role="EcuMT" value="5566858533820257537" />
    <property role="TrG5h" value="ImpactClass" />
    <property role="34LRSv" value="impact class" />
    <property role="R4oN_" value="Impact class with its levels" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdllp" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257625" />
      <property role="20kJfa" value="levels" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4P1t5ufdlk2" resolve="ImpactLevel" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllq" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlk2">
    <property role="EcuMT" value="5566858533820257538" />
    <property role="TrG5h" value="ImpactLevel" />
    <property role="34LRSv" value="impact level" />
    <property role="R4oN_" value="Level of an impact class" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdllr" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257627" />
      <property role="20kJfa" value="rating" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlk4" resolve="ImpactScaleLevel" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlls" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlk3">
    <property role="EcuMT" value="5566858533820257539" />
    <property role="TrG5h" value="ImpactScale" />
    <property role="34LRSv" value="impact scale" />
    <property role="R4oN_" value="Overall impact scale, lowest level first" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdllt" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257629" />
      <property role="20kJfa" value="levels" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4P1t5ufdlk4" resolve="ImpactScaleLevel" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllu" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlk4">
    <property role="EcuMT" value="5566858533820257540" />
    <property role="TrG5h" value="ImpactScaleLevel" />
    <property role="34LRSv" value="impact scale level" />
    <property role="R4oN_" value="Level of the overall impact scale" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="4P1t5ufdllv" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
    <node concept="1TJgyi" id="7PU2AjVZkPu" role="1TKVEl">
      <property role="IQ2nx" value="9041550630740381022" />
      <property role="TrG5h" value="value" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlk5">
    <property role="EcuMT" value="5566858533820257541" />
    <property role="TrG5h" value="LikelihoodFactor" />
    <property role="34LRSv" value="likelihood factor" />
    <property role="R4oN_" value="Likelihood factor with its levels" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdllw" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257632" />
      <property role="20kJfa" value="levels" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4P1t5ufdlk6" resolve="LikelihoodFactorLevel" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllx" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlk6">
    <property role="EcuMT" value="5566858533820257542" />
    <property role="TrG5h" value="LikelihoodFactorLevel" />
    <property role="34LRSv" value="likelihood factor level" />
    <property role="R4oN_" value="Level of a likelihood factor" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="4P1t5ufdlly" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257634" />
      <property role="TrG5h" value="value" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllz" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlk7">
    <property role="EcuMT" value="5566858533820257543" />
    <property role="TrG5h" value="Roles" />
    <property role="34LRSv" value="roles" />
    <property role="R4oN_" value="Approval roles" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdll$" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257636" />
      <property role="20kJfa" value="roles" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdlk8" resolve="Role" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdll_" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlk8">
    <property role="EcuMT" value="5566858533820257544" />
    <property role="TrG5h" value="Role" />
    <property role="34LRSv" value="role" />
    <property role="R4oN_" value="Approval role" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="4P1t5ufdllA" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257638" />
      <property role="TrG5h" value="requiredForClosing" />
      <ref role="AX2Wp" to="tpck:fKAQMTB" resolve="boolean" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllB" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlk9">
    <property role="EcuMT" value="5566858533820257545" />
    <property role="TrG5h" value="TreatmentOptions" />
    <property role="34LRSv" value="treatment options" />
    <property role="R4oN_" value="Risk treatment options" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdllC" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257640" />
      <property role="20kJfa" value="options" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4P1t5ufdlka" resolve="TreatmentOption" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllD" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlka">
    <property role="EcuMT" value="5566858533820257546" />
    <property role="TrG5h" value="TreatmentOption" />
    <property role="34LRSv" value="treatment option" />
    <property role="R4oN_" value="Risk treatment option" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="4P1t5ufdllE" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
    <node concept="1TJgyi" id="1nk9htSGtHp" role="1TKVEl">
      <property role="IQ2nx" value="1572922952598543193" />
      <property role="TrG5h" value="expectsPlannedControl" />
      <ref role="AX2Wp" to="tpck:fKAQMTB" resolve="boolean" />
    </node>
    <node concept="PrWs8" id="yTHU0vUOyr" role="PzmwI">
      <ref role="PrY4T" node="yTHU0vUOyj" resolve="ITreatmentOption" />
    </node>
    <node concept="1TJgyj" id="yTHU0vUOyu" role="1TKVEi">
      <property role="IQ2ns" value="628735521353058462" />
      <property role="20kJfa" value="common" />
      <ref role="20lvS9" node="yTHU0vUOyi" resolve="CommonTreatmentOption" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkb">
    <property role="EcuMT" value="5566858533820257547" />
    <property role="TrG5h" value="SecurityProperties" />
    <property role="34LRSv" value="security properties" />
    <property role="R4oN_" value="Security properties" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdllF" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257643" />
      <property role="20kJfa" value="properties" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4P1t5ufdlkc" resolve="SecurityProperty" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllG" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkc">
    <property role="EcuMT" value="5566858533820257548" />
    <property role="TrG5h" value="SecurityProperty" />
    <property role="34LRSv" value="security property" />
    <property role="R4oN_" value="Security property (e.g. confidentiality)" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="4P1t5ufdllH" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkd">
    <property role="EcuMT" value="5566858533820257549" />
    <property role="TrG5h" value="PropagationOperations" />
    <property role="34LRSv" value="propagation operations" />
    <property role="R4oN_" value="Attack tree propagation operations" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdllI" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257646" />
      <property role="20kJfa" value="operations" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4P1t5ufdlke" resolve="PropagationOperation" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllJ" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlke">
    <property role="EcuMT" value="5566858533820257550" />
    <property role="TrG5h" value="PropagationOperation" />
    <property role="34LRSv" value="propagation operation" />
    <property role="R4oN_" value="Attack tree propagation operation" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="4P1t5ufdllK" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257648" />
      <property role="TrG5h" value="combine" />
      <ref role="AX2Wp" node="4P1t5ufdljy" resolve="Combination" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllL" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkf">
    <property role="EcuMT" value="5566858533820257551" />
    <property role="TrG5h" value="LikelihoodScale" />
    <property role="34LRSv" value="likelihood scale" />
    <property role="R4oN_" value="Likelihood levels (attack feasibility in ISO/SAE 21434), optionally computed from likelihood factors" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4i9vCyoITkB" role="1TKVEi">
      <property role="IQ2ns" value="4938617591531541799" />
      <property role="20kJfa" value="factors" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4i9vCyoITkz" resolve="LikelihoodFactorRef" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdllM" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257650" />
      <property role="20kJfa" value="levels" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4P1t5ufdlkg" resolve="LikelihoodLevel" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllN" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkg">
    <property role="EcuMT" value="5566858533820257552" />
    <property role="TrG5h" value="LikelihoodLevel" />
    <property role="34LRSv" value="likelihood level" />
    <property role="R4oN_" value="Likelihood level (attack feasibility in ISO/SAE 21434)" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="4P1t5ufdllO" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257652" />
      <property role="TrG5h" value="minScore" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdllP" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
    <node concept="1TJgyi" id="7PU2AjVZkPx" role="1TKVEl">
      <property role="IQ2nx" value="9041550630740381025" />
      <property role="TrG5h" value="value" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkh">
    <property role="EcuMT" value="5566858533820257553" />
    <property role="TrG5h" value="RiskMatrix" />
    <property role="34LRSv" value="risk matrix" />
    <property role="R4oN_" value="Risk level per impact and feasibility" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="4P1t5ufdllR" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
    <node concept="1TJgyj" id="4i9vCyoKsGF" role="1TKVEi">
      <property role="IQ2ns" value="4938617591531948843" />
      <property role="20kJfa" value="rows" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4i9vCyoKsGy" resolve="RiskMatrixRow" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkj">
    <property role="EcuMT" value="5566858533820257555" />
    <property role="TrG5h" value="ThreatClass" />
    <property role="34LRSv" value="threat class" />
    <property role="R4oN_" value="Threat class of a threat catalog (e.g. STRIDE)" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="catalog" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="4P1t5ufdllV" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkk">
    <property role="EcuMT" value="5566858533820257556" />
    <property role="TrG5h" value="Iteration" />
    <property role="34LRSv" value="iteration" />
    <property role="R4oN_" value="Closed iteration; named by its folder" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="iteration" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="4P1t5ufdllW" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257660" />
      <property role="TrG5h" value="title" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
    <node concept="1TJgyi" id="4P1t5ufdllX" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257661" />
      <property role="TrG5h" value="model" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
    <node concept="1TJgyi" id="4P1t5ufdllY" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257662" />
      <property role="TrG5h" value="closed" />
      <ref role="AX2Wp" node="4P1t5ufdljq" resolve="date" />
    </node>
    <node concept="1TJgyi" id="4P1t5ufdllZ" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257663" />
      <property role="TrG5h" value="closedBy" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
    <node concept="1TJgyi" id="4P1t5ufdlm0" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257664" />
      <property role="TrG5h" value="tool" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlm1" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257665" />
      <property role="20kJfa" value="approvals" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdlkl" resolve="Approval" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlm2" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257666" />
      <property role="20kJfa" value="corrections" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdlkm" resolve="Correction" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlm3" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkl">
    <property role="EcuMT" value="5566858533820257557" />
    <property role="TrG5h" value="Approval" />
    <property role="R4oN_" value="Approval of an iteration by a role" />
    <property role="3GE5qa" value="iteration" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="4P1t5ufdlm4" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257668" />
      <property role="TrG5h" value="by" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
    <node concept="1TJgyi" id="4P1t5ufdlm5" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257669" />
      <property role="TrG5h" value="date" />
      <ref role="AX2Wp" node="4P1t5ufdljq" resolve="date" />
    </node>
    <node concept="1TJgyi" id="4P1t5ufdlm6" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257670" />
      <property role="TrG5h" value="comment" />
      <ref role="AX2Wp" node="4P1t5ufdljp" resolve="text" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlm7" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257671" />
      <property role="20kJfa" value="role" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlk8" resolve="Role" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkm">
    <property role="EcuMT" value="5566858533820257558" />
    <property role="TrG5h" value="Correction" />
    <property role="R4oN_" value="Correction of a closed iteration" />
    <property role="3GE5qa" value="iteration" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="4P1t5ufdlm8" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257672" />
      <property role="TrG5h" value="date" />
      <ref role="AX2Wp" node="4P1t5ufdljq" resolve="date" />
    </node>
    <node concept="1TJgyi" id="4P1t5ufdlm9" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257673" />
      <property role="TrG5h" value="reason" />
      <ref role="AX2Wp" node="4P1t5ufdljp" resolve="text" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkn">
    <property role="EcuMT" value="5566858533820257559" />
    <property role="TrG5h" value="IterationResults" />
    <property role="34LRSv" value="iteration results" />
    <property role="R4oN_" value="Frozen computed values of a closed iteration" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="iteration" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlma" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257674" />
      <property role="20kJfa" value="consequences" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdlko" resolve="ConsequenceResult" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlmb" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257675" />
      <property role="20kJfa" value="attackSteps" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdlkp" resolve="AttackStepResult" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlmc" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257676" />
      <property role="20kJfa" value="threatScenarios" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdlkq" resolve="ThreatScenarioResult" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlmd" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257677" />
      <property role="20kJfa" value="risks" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdlkr" resolve="RiskResult" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlme" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlko">
    <property role="EcuMT" value="5566858533820257560" />
    <property role="TrG5h" value="ConsequenceResult" />
    <property role="R4oN_" value="Frozen impact of a damage scenario" />
    <property role="3GE5qa" value="iteration" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlmf" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257679" />
      <property role="20kJfa" value="element" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljO" resolve="Consequence" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlmg" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257680" />
      <property role="20kJfa" value="impact" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlk4" resolve="ImpactScaleLevel" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlmh" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkv" resolve="IKeyed" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkp">
    <property role="EcuMT" value="5566858533820257561" />
    <property role="TrG5h" value="AttackStepResult" />
    <property role="R4oN_" value="Frozen attack potential and feasibility of an attack step" />
    <property role="3GE5qa" value="iteration" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="4P1t5ufdlmi" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257682" />
      <property role="TrG5h" value="attackPotential" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlmj" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257683" />
      <property role="20kJfa" value="element" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkz" resolve="IAttackLeaf" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlmk" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257684" />
      <property role="20kJfa" value="feasibility" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkg" resolve="LikelihoodLevel" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlml" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkv" resolve="IKeyed" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkq">
    <property role="EcuMT" value="5566858533820257562" />
    <property role="TrG5h" value="ThreatScenarioResult" />
    <property role="R4oN_" value="Frozen feasibility of a threat" />
    <property role="3GE5qa" value="iteration" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufdlmm" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257686" />
      <property role="20kJfa" value="element" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkx" resolve="IThreat" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlmn" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257687" />
      <property role="20kJfa" value="feasibility" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkg" resolve="LikelihoodLevel" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlmo" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkv" resolve="IKeyed" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufdlkr">
    <property role="EcuMT" value="5566858533820257563" />
    <property role="TrG5h" value="RiskResult" />
    <property role="R4oN_" value="Frozen feasibility, impact and level of a risk" />
    <property role="3GE5qa" value="iteration" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="4P1t5ufdlmp" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257689" />
      <property role="TrG5h" value="level" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlmq" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257690" />
      <property role="20kJfa" value="element" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljW" resolve="Risk" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlmr" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257691" />
      <property role="20kJfa" value="feasibility" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkg" resolve="LikelihoodLevel" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufdlms" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820257692" />
      <property role="20kJfa" value="impact" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlk4" resolve="ImpactScaleLevel" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlmt" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkv" resolve="IKeyed" />
    </node>
  </node>
  <node concept="PlHQZ" id="4P1t5ufdlks">
    <property role="EcuMT" value="5566858533820257564" />
    <property role="TrG5h" value="IArqnElement" />
    <property role="R4oN_" value="Named analysis element: name, title, description" />
    <property role="3GE5qa" value="base" />
    <node concept="1TJgyi" id="4P1t5ufdlmu" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257694" />
      <property role="TrG5h" value="title" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
    <node concept="1TJgyi" id="4P1t5ufdlmv" role="1TKVEl">
      <property role="IQ2nx" value="5566858533820257695" />
      <property role="TrG5h" value="description" />
      <ref role="AX2Wp" node="4P1t5ufdljp" resolve="text" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlmw" role="PrDN$">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="PlHQZ" id="4P1t5ufdlkt">
    <property role="EcuMT" value="5566858533820257565" />
    <property role="TrG5h" value="IArqnRoot" />
    <property role="R4oN_" value="Named root element; stored as &lt;default folder&gt;/&lt;name&gt;.yaml" />
    <property role="3GE5qa" value="base" />
    <node concept="PrWs8" id="4P1t5ufdlmx" role="PrDN$">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
    <node concept="PrWs8" id="f9QWLPw3RB" role="PrDN$">
      <ref role="PrY4T" node="f9QWLPw3Rz" resolve="IFileElement" />
    </node>
  </node>
  <node concept="PlHQZ" id="4P1t5ufdlku">
    <property role="EcuMT" value="5566858533820257566" />
    <property role="TrG5h" value="ISingletonRoot" />
    <property role="R4oN_" value="Root that exists at most once per model; stored under a fixed file name without name" />
    <property role="3GE5qa" value="base" />
    <node concept="PrWs8" id="f9QWLPw3RE" role="PrDN$">
      <ref role="PrY4T" node="f9QWLPw3Rz" resolve="IFileElement" />
    </node>
  </node>
  <node concept="PlHQZ" id="4P1t5ufdlkv">
    <property role="EcuMT" value="5566858533820257567" />
    <property role="TrG5h" value="IKeyed" />
    <property role="R4oN_" value="Written as 'key: value'; the first declared reference is the key" />
    <property role="3GE5qa" value="base" />
  </node>
  <node concept="PlHQZ" id="4P1t5ufdlkw">
    <property role="EcuMT" value="5566858533820257568" />
    <property role="TrG5h" value="IAsset" />
    <property role="R4oN_" value="Something damage scenarios and threats can concern" />
    <property role="3GE5qa" value="base" />
    <node concept="PrWs8" id="4P1t5ufdlmy" role="PrDN$">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
  <node concept="PlHQZ" id="4P1t5ufdlkx">
    <property role="EcuMT" value="5566858533820257569" />
    <property role="TrG5h" value="IThreat" />
    <property role="R4oN_" value="What a risk is about" />
    <property role="3GE5qa" value="base" />
    <node concept="PrWs8" id="4P1t5ufdlmz" role="PrDN$">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
  <node concept="PlHQZ" id="4P1t5ufdlky">
    <property role="EcuMT" value="5566858533820257570" />
    <property role="TrG5h" value="IFeasibilityRated" />
    <property role="R4oN_" value="Rated with likelihood factors; declares its own 'feasibility' child list" />
    <property role="3GE5qa" value="base" />
  </node>
  <node concept="PlHQZ" id="4P1t5ufdlkz">
    <property role="EcuMT" value="5566858533820257571" />
    <property role="TrG5h" value="IAttackLeaf" />
    <property role="R4oN_" value="Element an attack tree can reference" />
    <property role="3GE5qa" value="attack" />
    <node concept="PrWs8" id="4P1t5ufdlm$" role="PrDN$">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
    <node concept="PrWs8" id="4P1t5ufdlm_" role="PrDN$">
      <ref role="PrY4T" node="4P1t5ufdlky" resolve="IFeasibilityRated" />
    </node>
  </node>
  <node concept="1TIwiD" id="1UaPSoZEfMj">
    <property role="EcuMT" value="2200808339517537427" />
    <property role="TrG5h" value="ThreatRef" />
    <property role="R4oN_" value="Reference to a threat" />
    <property role="3GE5qa" value="refs" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="1UaPSoZEfMm" role="1TKVEi">
      <property role="IQ2ns" value="2200808339517537430" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkx" resolve="IThreat" />
    </node>
  </node>
  <node concept="1TIwiD" id="1UaPSoZEfMl">
    <property role="EcuMT" value="2200808339517537429" />
    <property role="TrG5h" value="ImpactLimit" />
    <property role="R4oN_" value="Consequence a control limits, with the remaining impact per class" />
    <property role="3GE5qa" value="treatment" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="1UaPSoZEfMq" role="1TKVEi">
      <property role="IQ2ns" value="2200808339517537434" />
      <property role="20kJfa" value="impact" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4P1t5ufdljQ" resolve="ImpactRating" />
    </node>
    <node concept="1TJgyj" id="1UaPSoZEfMr" role="1TKVEi">
      <property role="IQ2ns" value="2200808339517537435" />
      <property role="20kJfa" value="consequence" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljO" resolve="Consequence" />
    </node>
    <node concept="PrWs8" id="1UaPSoZEfMs" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkv" resolve="IKeyed" />
    </node>
  </node>
  <node concept="1TIwiD" id="f9QWLPw3Ry">
    <property role="EcuMT" value="272990923623775714" />
    <property role="TrG5h" value="ElementFile" />
    <property role="34LRSv" value="arqn file" />
    <property role="R4oN_" value="One YAML file of an arqn model: one element or several, one document each" />
    <property role="19KtqR" value="true" />
    <property role="3GE5qa" value="base" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="f9QWLPw3R$" role="1TKVEi">
      <property role="IQ2ns" value="272990923623775716" />
      <property role="20kJfa" value="elements" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="f9QWLPw3Rz" resolve="IFileElement" />
    </node>
    <node concept="PrWs8" id="2aeIwIk1SUM" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="PlHQZ" id="f9QWLPw3Rz">
    <property role="EcuMT" value="272990923623775715" />
    <property role="TrG5h" value="IFileElement" />
    <property role="R4oN_" value="Element stored as one YAML document of an arqn file" />
    <property role="3GE5qa" value="base" />
  </node>
  <node concept="1TIwiD" id="5lPV9Aggsdo">
    <property role="EcuMT" value="6158088209793401688" />
    <property role="TrG5h" value="MitigationNode" />
    <property role="R4oN_" value="Node of a mitigation tree: what an attacker must defeat at an attack step" />
    <property role="R5$K7" value="true" />
    <property role="3GE5qa" value="treatment" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
  </node>
  <node concept="1TIwiD" id="5lPV9Aggsdp">
    <property role="EcuMT" value="6158088209793401689" />
    <property role="TrG5h" value="MitigationPropagation" />
    <property role="R4oN_" value="and/or over mitigation tree nodes" />
    <property role="3GE5qa" value="treatment" />
    <property role="34LRSv" value="and / or" />
    <ref role="1TJDcQ" node="5lPV9Aggsdo" resolve="MitigationNode" />
    <node concept="1TJgyj" id="5lPV9Aggsdq" role="1TKVEi">
      <property role="IQ2ns" value="6158088209793401690" />
      <property role="20kJfa" value="nodes" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="5lPV9Aggsdo" resolve="MitigationNode" />
    </node>
    <node concept="1TJgyj" id="5lPV9Aggsdr" role="1TKVEi">
      <property role="IQ2ns" value="6158088209793401691" />
      <property role="20kJfa" value="operation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlke" resolve="PropagationOperation" />
    </node>
    <node concept="PrWs8" id="5lPV9Aggsds" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkv" resolve="IKeyed" />
    </node>
  </node>
  <node concept="1TIwiD" id="4i9vCyoITkz">
    <property role="EcuMT" value="4938617591531541795" />
    <property role="TrG5h" value="LikelihoodFactorRef" />
    <property role="R4oN_" value="Reference to a likelihood factor" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4i9vCyoITk$" role="1TKVEi">
      <property role="IQ2ns" value="4938617591531541796" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlk5" resolve="LikelihoodFactor" />
    </node>
  </node>
  <node concept="1TIwiD" id="4i9vCyoKsGx">
    <property role="EcuMT" value="4938617591531948833" />
    <property role="TrG5h" value="RiskMatrixCell" />
    <property role="R4oN_" value="Risk level for one likelihood level in a risk matrix row" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4i9vCyoKsG$" role="1TKVEi">
      <property role="IQ2ns" value="4938617591531948836" />
      <property role="20kJfa" value="likelihood" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkg" resolve="LikelihoodLevel" />
    </node>
    <node concept="PrWs8" id="4i9vCyoKsG_" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkv" resolve="IKeyed" />
    </node>
    <node concept="1TJgyj" id="7PU2AjVZkP$" role="1TKVEi">
      <property role="IQ2ns" value="9041550630740381028" />
      <property role="20kJfa" value="level" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="7PU2AjVZkP9" resolve="RiskLevel" />
    </node>
  </node>
  <node concept="1TIwiD" id="4i9vCyoKsGy">
    <property role="EcuMT" value="4938617591531948834" />
    <property role="TrG5h" value="RiskMatrixRow" />
    <property role="R4oN_" value="Risk levels for one overall impact level" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4i9vCyoKsGA" role="1TKVEi">
      <property role="IQ2ns" value="4938617591531948838" />
      <property role="20kJfa" value="levels" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4i9vCyoKsGx" resolve="RiskMatrixCell" />
    </node>
    <node concept="1TJgyj" id="4i9vCyoKsGB" role="1TKVEi">
      <property role="IQ2ns" value="4938617591531948839" />
      <property role="20kJfa" value="impact" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlk4" resolve="ImpactScaleLevel" />
    </node>
    <node concept="PrWs8" id="4i9vCyoKsGC" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkv" resolve="IKeyed" />
    </node>
  </node>
  <node concept="1TIwiD" id="6vMimNYjOBy">
    <property role="EcuMT" value="7490129862742460898" />
    <property role="TrG5h" value="ControlClass" />
    <property role="34LRSv" value="control class" />
    <property role="R4oN_" value="Control class of a control catalog, with the recommended effort to break such a control" />
    <property role="3GE5qa" value="catalog" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="6vMimNYjOBz" role="1TKVEi">
      <property role="IQ2ns" value="7490129862742460899" />
      <property role="20kJfa" value="feasibility" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljR" resolve="FactorRating" />
    </node>
    <node concept="PrWs8" id="6vMimNYjOB$" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
    <node concept="PrWs8" id="6vMimNYjOB_" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlky" resolve="IFeasibilityRated" />
    </node>
  </node>
  <node concept="25R3W" id="1nk9htSGtHg">
    <property role="3F6X1D" value="1572922952598543184" />
    <property role="TrG5h" value="ControlStatus" />
    <ref role="1H5jkz" node="1nk9htSGtHi" resolve="Implemented" />
    <node concept="25R33" id="1nk9htSGtHi" role="25R1y">
      <property role="3tVfz5" value="1894195320541445048" />
      <property role="TrG5h" value="Implemented" />
      <property role="1L1pqM" value="Implemented" />
    </node>
    <node concept="25R33" id="1nk9htSGtHj" role="25R1y">
      <property role="3tVfz5" value="2483657206955528039" />
      <property role="TrG5h" value="Planned" />
      <property role="1L1pqM" value="Planned" />
    </node>
  </node>
  <node concept="1TIwiD" id="T6XkNXPeV5">
    <property role="EcuMT" value="1028779275925647045" />
    <property role="TrG5h" value="ElementRef" />
    <property role="R4oN_" value="Reference to any analysis element" />
    <property role="3GE5qa" value="refs" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="T6XkNXPeV7" role="1TKVEi">
      <property role="IQ2ns" value="1028779275925647047" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
  <node concept="1TIwiD" id="T6XkNXPeV6">
    <property role="EcuMT" value="1028779275925647046" />
    <property role="TrG5h" value="Report" />
    <property role="34LRSv" value="report" />
    <property role="R4oN_" value="Elements to export together, e.g. as PDF" />
    <property role="3GE5qa" value="report" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="T6XkNXPeVa" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
    <node concept="1TJgyj" id="3NVqU100EtE" role="1TKVEi">
      <property role="IQ2ns" value="4394224197442905962" />
      <property role="20kJfa" value="content" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="3NVqU100Etl" resolve="ReportBlock" />
    </node>
  </node>
  <node concept="25R3W" id="3NVqU100Et1">
    <property role="3F6X1D" value="4394224197442905921" />
    <property role="TrG5h" value="ReportTable" />
    <node concept="25R33" id="3NVqU100Et3" role="25R1y">
      <property role="3tVfz5" value="6450532641712794035" />
      <property role="TrG5h" value="Components" />
      <property role="1L1pqM" value="Components" />
    </node>
    <node concept="25R33" id="3NVqU100Et4" role="25R1y">
      <property role="3tVfz5" value="3527148359504142638" />
      <property role="TrG5h" value="Channels" />
      <property role="1L1pqM" value="Channels" />
    </node>
    <node concept="25R33" id="3NVqU100Et5" role="25R1y">
      <property role="3tVfz5" value="6298175598772575630" />
      <property role="TrG5h" value="DataFlows" />
      <property role="1L1pqM" value="DataFlows" />
    </node>
    <node concept="25R33" id="3NVqU100Et6" role="25R1y">
      <property role="3tVfz5" value="8278877246249870378" />
      <property role="TrG5h" value="Data" />
      <property role="1L1pqM" value="Data" />
    </node>
    <node concept="25R33" id="3NVqU100Et7" role="25R1y">
      <property role="3tVfz5" value="8623905088909801609" />
      <property role="TrG5h" value="Functions" />
      <property role="1L1pqM" value="Functions" />
    </node>
    <node concept="25R33" id="3NVqU100Et8" role="25R1y">
      <property role="3tVfz5" value="4963415715548630956" />
      <property role="TrG5h" value="Consequences" />
      <property role="1L1pqM" value="Consequences" />
    </node>
    <node concept="25R33" id="3NVqU100Et9" role="25R1y">
      <property role="3tVfz5" value="2646253946624348120" />
      <property role="TrG5h" value="ThreatScenarios" />
      <property role="1L1pqM" value="ThreatScenarios" />
    </node>
    <node concept="25R33" id="3cLIQyvgO2A" role="25R1y">
      <property role="3tVfz5" value="3688935627816124582" />
      <property role="TrG5h" value="RiskEvents" />
      <property role="1L1pqM" value="RiskEvents" />
    </node>
    <node concept="25R33" id="2uxdgB020ts" role="25R1y">
      <property role="3tVfz5" value="2855621954722334556" />
      <property role="TrG5h" value="HazardousEvents" />
      <property role="1L1pqM" value="HazardousEvents" />
    </node>
    <node concept="25R33" id="3NVqU100Eta" role="25R1y">
      <property role="3tVfz5" value="3004221752924294806" />
      <property role="TrG5h" value="AttackSteps" />
      <property role="1L1pqM" value="AttackSteps" />
    </node>
    <node concept="25R33" id="3NVqU100Etb" role="25R1y">
      <property role="3tVfz5" value="2087006088627174096" />
      <property role="TrG5h" value="Controls" />
      <property role="1L1pqM" value="Controls" />
    </node>
    <node concept="25R33" id="3NVqU100Etc" role="25R1y">
      <property role="3tVfz5" value="6180400417096783653" />
      <property role="TrG5h" value="Risks" />
      <property role="1L1pqM" value="Risks" />
    </node>
    <node concept="25R33" id="3NVqU100Etd" role="25R1y">
      <property role="3tVfz5" value="77633771556530416" />
      <property role="TrG5h" value="Treatment" />
      <property role="1L1pqM" value="Treatment" />
    </node>
    <node concept="25R33" id="3NVqU100Ete" role="25R1y">
      <property role="3tVfz5" value="7830783361361435290" />
      <property role="TrG5h" value="Goals" />
      <property role="1L1pqM" value="Goals" />
    </node>
    <node concept="25R33" id="3NVqU100Etf" role="25R1y">
      <property role="3tVfz5" value="7617541227184346149" />
      <property role="TrG5h" value="Requirements" />
      <property role="1L1pqM" value="Requirements" />
    </node>
    <node concept="25R33" id="3NVqU100Etg" role="25R1y">
      <property role="3tVfz5" value="8068022438111595292" />
      <property role="TrG5h" value="Claims" />
      <property role="1L1pqM" value="Claims" />
    </node>
    <node concept="25R33" id="3NVqU100Eth" role="25R1y">
      <property role="3tVfz5" value="9098724832338924361" />
      <property role="TrG5h" value="RiskMatrix" />
      <property role="1L1pqM" value="RiskMatrix" />
    </node>
    <node concept="25R33" id="3V43oOQOtXf" role="25R1y">
      <property role="3tVfz5" value="4522754825948094287" />
      <property role="TrG5h" value="Register" />
      <property role="1L1pqM" value="Register" />
    </node>
  </node>
  <node concept="1TIwiD" id="3NVqU100Etk">
    <property role="EcuMT" value="4394224197442905940" />
    <property role="TrG5h" value="SystemDiagram" />
    <property role="34LRSv" value="system diagram" />
    <property role="R4oN_" value="A component drawn with its parts and the data flows around it" />
    <property role="3GE5qa" value="item" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="3NVqU100Ett" role="1TKVEi">
      <property role="IQ2ns" value="4394224197442905949" />
      <property role="20kJfa" value="root" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljJ" resolve="Component" />
    </node>
    <node concept="PrWs8" id="3NVqU100Etu" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
    <node concept="1TJgyi" id="3V6KUF7DBoj" role="1TKVEl">
      <property role="IQ2nx" value="4523518014001673747" />
      <property role="TrG5h" value="view" />
      <ref role="AX2Wp" node="2tyjuWyV3cZ" resolve="DiagramView" />
    </node>
  </node>
  <node concept="1TIwiD" id="3NVqU100Etl">
    <property role="EcuMT" value="4394224197442905941" />
    <property role="TrG5h" value="ReportBlock" />
    <property role="R4oN_" value="Part of a report" />
    <property role="R5$K7" value="true" />
    <property role="3GE5qa" value="report" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
  </node>
  <node concept="1TIwiD" id="3NVqU100Etm">
    <property role="EcuMT" value="4394224197442905942" />
    <property role="TrG5h" value="TextBlock" />
    <property role="34LRSv" value="text" />
    <property role="R4oN_" value="Markdown text" />
    <property role="3GE5qa" value="report" />
    <ref role="1TJDcQ" node="3NVqU100Etl" resolve="ReportBlock" />
    <node concept="1TJgyi" id="3NVqU100Etv" role="1TKVEl">
      <property role="IQ2nx" value="4394224197442905951" />
      <property role="TrG5h" value="text" />
      <ref role="AX2Wp" node="4P1t5ufdljp" resolve="text" />
    </node>
  </node>
  <node concept="1TIwiD" id="3NVqU100Etn">
    <property role="EcuMT" value="4394224197442905943" />
    <property role="TrG5h" value="ContentsBlock" />
    <property role="34LRSv" value="contents" />
    <property role="R4oN_" value="Table of contents" />
    <property role="3GE5qa" value="report" />
    <ref role="1TJDcQ" node="3NVqU100Etl" resolve="ReportBlock" />
  </node>
  <node concept="1TIwiD" id="3NVqU100Eto">
    <property role="EcuMT" value="4394224197442905944" />
    <property role="TrG5h" value="TableBlock" />
    <property role="34LRSv" value="table" />
    <property role="R4oN_" value="A table of all elements of one kind" />
    <property role="3GE5qa" value="report" />
    <ref role="1TJDcQ" node="3NVqU100Etl" resolve="ReportBlock" />
    <node concept="1TJgyi" id="3NVqU100Etw" role="1TKVEl">
      <property role="IQ2nx" value="4394224197442905952" />
      <property role="TrG5h" value="of" />
      <ref role="AX2Wp" node="3NVqU100Et1" resolve="ReportTable" />
    </node>
  </node>
  <node concept="1TIwiD" id="3NVqU100Etp">
    <property role="EcuMT" value="4394224197442905945" />
    <property role="TrG5h" value="DiagramBlock" />
    <property role="34LRSv" value="diagram" />
    <property role="R4oN_" value="A system diagram" />
    <property role="3GE5qa" value="report" />
    <ref role="1TJDcQ" node="3NVqU100Etl" resolve="ReportBlock" />
    <node concept="1TJgyj" id="3NVqU100Etx" role="1TKVEi">
      <property role="IQ2ns" value="4394224197442905953" />
      <property role="20kJfa" value="diagram" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="3NVqU100Etk" resolve="SystemDiagram" />
    </node>
  </node>
  <node concept="1TIwiD" id="3NVqU100Etq">
    <property role="EcuMT" value="4394224197442905946" />
    <property role="TrG5h" value="AttackTreeBlock" />
    <property role="34LRSv" value="attack tree" />
    <property role="R4oN_" value="The attack tree of a threat scenario, attack step or risk" />
    <property role="3GE5qa" value="report" />
    <ref role="1TJDcQ" node="3NVqU100Etl" resolve="ReportBlock" />
    <node concept="1TJgyj" id="3NVqU100Ety" role="1TKVEi">
      <property role="IQ2ns" value="4394224197442905954" />
      <property role="20kJfa" value="of" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
  <node concept="1TIwiD" id="3NVqU100Etr">
    <property role="EcuMT" value="4394224197442905947" />
    <property role="TrG5h" value="RiskChartBlock" />
    <property role="34LRSv" value="risk chart" />
    <property role="R4oN_" value="Risks by feasibility and impact" />
    <property role="3GE5qa" value="report" />
    <ref role="1TJDcQ" node="3NVqU100Etl" resolve="ReportBlock" />
  </node>
  <node concept="1TIwiD" id="3NVqU100Ets">
    <property role="EcuMT" value="4394224197442905948" />
    <property role="TrG5h" value="DetailsBlock" />
    <property role="34LRSv" value="details" />
    <property role="R4oN_" value="Elements with their texts, values and trees" />
    <property role="3GE5qa" value="report" />
    <ref role="1TJDcQ" node="3NVqU100Etl" resolve="ReportBlock" />
    <node concept="1TJgyj" id="3NVqU100Etz" role="1TKVEi">
      <property role="IQ2ns" value="4394224197442905955" />
      <property role="20kJfa" value="elements" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="T6XkNXPeV5" resolve="ElementRef" />
    </node>
  </node>
  <node concept="25R3W" id="3V6KUF7DBo7">
    <property role="3F6X1D" value="4523518014001673735" />
    <property role="TrG5h" value="ComponentLayer" />
    <ref role="1H5jkz" node="3V6KUF7DBo9" resolve="Infrastructure" />
    <node concept="25R33" id="3V6KUF7DBo9" role="25R1y">
      <property role="3tVfz5" value="1740392882311750497" />
      <property role="TrG5h" value="Infrastructure" />
      <property role="1L1pqM" value="Infrastructure" />
    </node>
    <node concept="25R33" id="3V6KUF7DBoa" role="25R1y">
      <property role="3tVfz5" value="4835475482391043719" />
      <property role="TrG5h" value="Application" />
      <property role="1L1pqM" value="Application" />
    </node>
  </node>
  <node concept="1TIwiD" id="tmbqnt023e">
    <property role="EcuMT" value="528660196663238862" />
    <property role="TrG5h" value="ComponentRef" />
    <property role="R4oN_" value="Embeds a component defined in its own file as a part" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="tmbqnt023g" role="1TKVEi">
      <property role="IQ2ns" value="528660196663238864" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdljJ" resolve="Component" />
    </node>
    <node concept="PrWs8" id="tmbqnt023h" role="PzmwI">
      <ref role="PrY4T" node="tmbqnt023f" resolve="IComponentPart" />
    </node>
  </node>
  <node concept="PlHQZ" id="tmbqnt023f">
    <property role="EcuMT" value="528660196663238863" />
    <property role="TrG5h" value="IComponentPart" />
    <property role="R4oN_" value="An entry of a component's parts: a component defined in place, or one defined elsewhere" />
  </node>
  <node concept="25R3W" id="2tyjuWyV3cZ">
    <property role="3F6X1D" value="2837916404675261247" />
    <property role="TrG5h" value="DiagramView" />
    <ref role="1H5jkz" node="2tyjuWyV3d1" resolve="Infrastructure" />
    <node concept="25R33" id="2tyjuWyV3d1" role="25R1y">
      <property role="3tVfz5" value="1084090691633446415" />
      <property role="TrG5h" value="Infrastructure" />
      <property role="1L1pqM" value="Infrastructure" />
    </node>
    <node concept="25R33" id="2tyjuWyV3d2" role="25R1y">
      <property role="3tVfz5" value="4187918063029453657" />
      <property role="TrG5h" value="Application" />
      <property role="1L1pqM" value="Application" />
    </node>
  </node>
  <node concept="1TIwiD" id="3V43oOQJVDu">
    <property role="EcuMT" value="4522754825946905182" />
    <property role="TrG5h" value="ComponentType" />
    <property role="R4oN_" value="A kind of component the methodology knows, e.g. Hardware, Platform, Software" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="3V43oOQJVDw" role="1TKVEl">
      <property role="IQ2nx" value="4522754825946905184" />
      <property role="TrG5h" value="layer" />
      <ref role="AX2Wp" node="3V6KUF7DBo7" resolve="ComponentLayer" />
    </node>
    <node concept="1TJgyi" id="3V43oOQJVDx" role="1TKVEl">
      <property role="IQ2nx" value="4522754825946905185" />
      <property role="TrG5h" value="hosted" />
      <ref role="AX2Wp" to="tpck:fKAQMTB" resolve="boolean" />
    </node>
    <node concept="PrWs8" id="3V43oOQJVDy" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
  <node concept="1TIwiD" id="3V43oOQJVDv">
    <property role="EcuMT" value="4522754825946905183" />
    <property role="TrG5h" value="ComponentTypes" />
    <property role="34LRSv" value="component types" />
    <property role="R4oN_" value="The component types of a methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="3V43oOQJVDz" role="1TKVEi">
      <property role="IQ2ns" value="4522754825946905187" />
      <property role="20kJfa" value="types" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="3V43oOQJVDu" resolve="ComponentType" />
    </node>
    <node concept="PrWs8" id="3V43oOQJVD$" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="3V43oOQMAVM">
    <property role="EcuMT" value="4522754825947606770" />
    <property role="TrG5h" value="RiskSelection" />
    <property role="R4oN_" value="Selects the risks of imported models at or above a common risk level" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="3V43oOQMAVO" role="1TKVEl">
      <property role="IQ2nx" value="4522754825947606772" />
      <property role="TrG5h" value="from" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
    <node concept="1TJgyj" id="7PU2AjVZkPB" role="1TKVEi">
      <property role="IQ2ns" value="9041550630740381031" />
      <property role="20kJfa" value="atLeast" />
      <ref role="20lvS9" node="7PU2AjVZkP7" resolve="CommonRiskLevel" />
    </node>
  </node>
  <node concept="1TIwiD" id="3V43oOQMAVN">
    <property role="EcuMT" value="4522754825947606771" />
    <property role="TrG5h" value="RiskEvent" />
    <property role="34LRSv" value="risk event" />
    <property role="R4oN_" value="Something that may happen, rated directly with a likelihood level instead of an attack tree; may act on assets" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="3cLIQyvdgP0" role="1TKVEi">
      <property role="IQ2ns" value="3688935627815193920" />
      <property role="20kJfa" value="actsOn" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4P1t5ufdljC" resolve="AssetRef" />
    </node>
    <node concept="1TJgyj" id="3V43oOQMAVQ" role="1TKVEi">
      <property role="IQ2ns" value="4522754825947606774" />
      <property role="20kJfa" value="consequences" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4P1t5ufdljF" resolve="ConsequenceRef" />
    </node>
    <node concept="1TJgyj" id="3V43oOQMAVR" role="1TKVEi">
      <property role="IQ2ns" value="4522754825947606775" />
      <property role="20kJfa" value="bundles" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="3V43oOQMAVM" resolve="RiskSelection" />
    </node>
    <node concept="1TJgyj" id="3V43oOQMAVS" role="1TKVEi">
      <property role="IQ2ns" value="4522754825947606776" />
      <property role="20kJfa" value="likelihood" />
      <ref role="20lvS9" node="4P1t5ufdlkg" resolve="LikelihoodLevel" />
    </node>
    <node concept="PrWs8" id="3V43oOQMAVT" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
    <node concept="PrWs8" id="3V43oOQMAVU" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkx" resolve="IThreat" />
    </node>
    <node concept="1TJgyj" id="7VgGtdjLMEW" role="1TKVEi">
      <property role="IQ2ns" value="9137999165136513724" />
      <property role="20kJfa" value="basedOn" />
      <ref role="20lvS9" node="3V43oOQMAVN" resolve="RiskEvent" />
    </node>
  </node>
  <node concept="1TIwiD" id="3cLIQyvdgOR">
    <property role="EcuMT" value="3688935627815193911" />
    <property role="TrG5h" value="LikelihoodLimit" />
    <property role="R4oN_" value="Risk event a control makes less likely, with the remaining likelihood" />
    <property role="3GE5qa" value="treatment" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="3cLIQyvdgOS" role="1TKVEi">
      <property role="IQ2ns" value="3688935627815193912" />
      <property role="20kJfa" value="event" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="3V43oOQMAVN" resolve="RiskEvent" />
    </node>
    <node concept="1TJgyj" id="3cLIQyvdgOT" role="1TKVEi">
      <property role="IQ2ns" value="3688935627815193913" />
      <property role="20kJfa" value="likelihood" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4P1t5ufdlkg" resolve="LikelihoodLevel" />
    </node>
    <node concept="PrWs8" id="3cLIQyvdgOU" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlkv" resolve="IKeyed" />
    </node>
  </node>
  <node concept="25R3W" id="7PU2AjVZkOZ">
    <property role="3F6X1D" value="9041550630740380991" />
    <property role="TrG5h" value="RiskCombination" />
    <ref role="1H5jkz" node="7PU2AjVZkP1" resolve="product" />
    <node concept="25R33" id="7PU2AjVZkP1" role="25R1y">
      <property role="3tVfz5" value="1834784877589369530" />
      <property role="TrG5h" value="product" />
      <property role="1L1pqM" value="product" />
    </node>
    <node concept="25R33" id="7PU2AjVZkP2" role="25R1y">
      <property role="3tVfz5" value="1070022757783612101" />
      <property role="TrG5h" value="sum" />
      <property role="1L1pqM" value="sum" />
    </node>
    <node concept="25R33" id="7PU2AjVZkP3" role="25R1y">
      <property role="3tVfz5" value="2596547474594170488" />
      <property role="TrG5h" value="max" />
      <property role="1L1pqM" value="max" />
    </node>
  </node>
  <node concept="1TIwiD" id="7PU2AjVZkP6">
    <property role="EcuMT" value="9041550630740380998" />
    <property role="TrG5h" value="CommonRiskScale" />
    <property role="34LRSv" value="common risk scale" />
    <property role="R4oN_" value="The risk levels all methodologies are compared on, lowest first" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="7PU2AjVZkPc" role="1TKVEi">
      <property role="IQ2ns" value="9041550630740381004" />
      <property role="20kJfa" value="levels" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="7PU2AjVZkP7" resolve="CommonRiskLevel" />
    </node>
    <node concept="PrWs8" id="7PU2AjVZkPd" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="7PU2AjVZkP7">
    <property role="EcuMT" value="9041550630740380999" />
    <property role="TrG5h" value="CommonRiskLevel" />
    <property role="34LRSv" value="common risk level" />
    <property role="R4oN_" value="Level of the common risk scale" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="7PU2AjVZkPe" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
  <node concept="1TIwiD" id="7PU2AjVZkP8">
    <property role="EcuMT" value="9041550630740381000" />
    <property role="TrG5h" value="RiskLevels" />
    <property role="34LRSv" value="risk levels" />
    <property role="R4oN_" value="The methodology's own risk levels, lowest first, each placed on the common risk scale" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="7PU2AjVZkPf" role="1TKVEi">
      <property role="IQ2ns" value="9041550630740381007" />
      <property role="20kJfa" value="levels" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="7PU2AjVZkP9" resolve="RiskLevel" />
    </node>
    <node concept="PrWs8" id="7PU2AjVZkPg" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="7PU2AjVZkP9">
    <property role="EcuMT" value="9041550630740381001" />
    <property role="TrG5h" value="RiskLevel" />
    <property role="34LRSv" value="risk level" />
    <property role="R4oN_" value="A risk level of the methodology and where it lies on the common risk scale" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="7PU2AjVZkPh" role="1TKVEi">
      <property role="IQ2ns" value="9041550630740381009" />
      <property role="20kJfa" value="common" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="7PU2AjVZkP7" resolve="CommonRiskLevel" />
    </node>
    <node concept="PrWs8" id="7PU2AjVZkPi" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
  <node concept="1TIwiD" id="7PU2AjVZkPa">
    <property role="EcuMT" value="9041550630740381002" />
    <property role="TrG5h" value="RiskFormula" />
    <property role="34LRSv" value="risk formula" />
    <property role="R4oN_" value="Risk level from a score: the impact and likelihood values combined, then bands" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="7PU2AjVZkPj" role="1TKVEl">
      <property role="IQ2nx" value="9041550630740381011" />
      <property role="TrG5h" value="combine" />
      <ref role="AX2Wp" node="7PU2AjVZkOZ" resolve="RiskCombination" />
    </node>
    <node concept="1TJgyj" id="7PU2AjVZkPk" role="1TKVEi">
      <property role="IQ2ns" value="9041550630740381012" />
      <property role="20kJfa" value="bands" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="7PU2AjVZkPb" resolve="RiskBand" />
    </node>
    <node concept="PrWs8" id="7PU2AjVZkPl" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="7PU2AjVZkPb">
    <property role="EcuMT" value="9041550630740381003" />
    <property role="TrG5h" value="RiskBand" />
    <property role="R4oN_" value="Scores from a minimum on give a risk level" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="7PU2AjVZkPm" role="1TKVEl">
      <property role="IQ2nx" value="9041550630740381014" />
      <property role="TrG5h" value="minScore" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="1TJgyj" id="7PU2AjVZkPn" role="1TKVEi">
      <property role="IQ2ns" value="9041550630740381015" />
      <property role="20kJfa" value="level" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="7PU2AjVZkP9" resolve="RiskLevel" />
    </node>
  </node>
  <node concept="1TIwiD" id="yTHU0vUOyh">
    <property role="EcuMT" value="628735521353058449" />
    <property role="TrG5h" value="CommonTreatmentOptions" />
    <property role="34LRSv" value="common treatment options" />
    <property role="R4oN_" value="The treatment options all methodologies are compared on" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="yTHU0vUOyk" role="1TKVEi">
      <property role="IQ2ns" value="628735521353058452" />
      <property role="20kJfa" value="options" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="yTHU0vUOyi" resolve="CommonTreatmentOption" />
    </node>
    <node concept="PrWs8" id="yTHU0vUOyl" role="PzmwI">
      <ref role="PrY4T" node="4P1t5ufdlku" resolve="ISingletonRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="yTHU0vUOyi">
    <property role="EcuMT" value="628735521353058450" />
    <property role="TrG5h" value="CommonTreatmentOption" />
    <property role="34LRSv" value="common treatment option" />
    <property role="R4oN_" value="A general way to treat a risk (avoid, reduce, share, retain)" />
    <property role="3GE5qa" value="methodology" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="yTHU0vUOym" role="1TKVEl">
      <property role="IQ2nx" value="628735521353058454" />
      <property role="TrG5h" value="expectsPlannedControl" />
      <ref role="AX2Wp" to="tpck:fKAQMTB" resolve="boolean" />
    </node>
    <node concept="PrWs8" id="yTHU0vUOyn" role="PzmwI">
      <ref role="PrY4T" node="yTHU0vUOyj" resolve="ITreatmentOption" />
    </node>
  </node>
  <node concept="PlHQZ" id="yTHU0vUOyj">
    <property role="EcuMT" value="628735521353058451" />
    <property role="TrG5h" value="ITreatmentOption" />
    <property role="R4oN_" value="What a risk's treatment decision names: a methodology's own option or a common one" />
    <property role="3GE5qa" value="treatment" />
    <node concept="PrWs8" id="yTHU0vUOyo" role="PrDN$">
      <ref role="PrY4T" node="4P1t5ufdlks" resolve="IArqnElement" />
    </node>
  </node>
</model>

