<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:e7528c07-9269-4cb9-aa27-6595d79e759d(arqn.iso21434.structure)">
  <persistence version="9" />
  <languages>
    <devkit ref="78434eb8-b0e5-444b-850d-e7c4ad2da9ab(jetbrains.mps.devkit.aspect.structure)" />
  </languages>
  <imports>
    <import index="rih5" ref="r:51fbdd66-3e6e-4b27-b9df-8cf503f095fd(arqn.core.structure)" />
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" implicit="true" />
  </imports>
  <registry>
    <language id="c72da2b9-7cce-4447-8389-f407dc1158b7" name="jetbrains.mps.lang.structure">
      <concept id="1169125787135" name="jetbrains.mps.lang.structure.structure.AbstractConceptDeclaration" flags="ig" index="PkWjJ">
        <property id="6714410169261853888" name="conceptId" index="EcuMT" />
        <property id="4628067390765907488" name="conceptShortDescription" index="R4oN_" />
        <property id="5092175715804935370" name="conceptAlias" index="34LRSv" />
        <child id="1071489727083" name="linkDeclaration" index="1TKVEi" />
      </concept>
      <concept id="1169127622168" name="jetbrains.mps.lang.structure.structure.InterfaceConceptReference" flags="ig" index="PrWs8">
        <reference id="1169127628841" name="intfc" index="PrY4T" />
      </concept>
      <concept id="1071489090640" name="jetbrains.mps.lang.structure.structure.ConceptDeclaration" flags="ig" index="1TIwiD">
        <property id="1096454100552" name="rootable" index="19KtqR" />
        <reference id="1071489389519" name="extends" index="1TJDcQ" />
        <child id="1169129564478" name="implements" index="PzmwI" />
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
        <property id="1193676396447" name="virtualPackage" index="3GE5qa" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="1TIwiD" id="4P1t5ufd$m6">
    <property role="EcuMT" value="5566858533820319110" />
    <property role="TrG5h" value="ThreatScenario" />
    <property role="34LRSv" value="threat scenario" />
    <property role="R4oN_" value="ISO/SAE 21434 threat scenario" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="threat" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufd$m8" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820319112" />
      <property role="20kJfa" value="actsOn" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" to="rih5:4P1t5ufdljC" resolve="AssetRef" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufd$m9" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820319113" />
      <property role="20kJfa" value="consequences" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" to="rih5:4P1t5ufdljF" resolve="ConsequenceRef" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufd$ma" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820319114" />
      <property role="20kJfa" value="threatenedBy" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" to="rih5:4P1t5ufdljS" resolve="AttackTreeNode" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufd$mb" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820319115" />
      <property role="20kJfa" value="threatClass" />
      <ref role="20lvS9" to="rih5:4P1t5ufdlkj" resolve="ThreatClass" />
    </node>
    <node concept="PrWs8" id="4P1t5ufd$mc" role="PzmwI">
      <ref role="PrY4T" to="rih5:4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
    <node concept="PrWs8" id="4P1t5ufd$md" role="PzmwI">
      <ref role="PrY4T" to="rih5:4P1t5ufdlkx" resolve="IThreat" />
    </node>
    <node concept="1TJgyj" id="3V6KUF7DBom" role="1TKVEi">
      <property role="IQ2ns" value="4523518014001673750" />
      <property role="20kJfa" value="basedOn" />
      <ref role="20lvS9" node="4P1t5ufd$m6" resolve="ThreatScenario" />
    </node>
  </node>
  <node concept="1TIwiD" id="4P1t5ufd$m7">
    <property role="EcuMT" value="5566858533820319111" />
    <property role="TrG5h" value="AttackStep" />
    <property role="34LRSv" value="attack step" />
    <property role="R4oN_" value="ISO/SAE 21434 attack step" />
    <property role="19KtqR" value="false" />
    <property role="3GE5qa" value="threat" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4P1t5ufd$me" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820319118" />
      <property role="20kJfa" value="actsOn" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" to="rih5:4P1t5ufdljC" resolve="AssetRef" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufd$mf" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820319119" />
      <property role="20kJfa" value="refinedBy" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" to="rih5:4P1t5ufdljS" resolve="AttackTreeNode" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufd$mg" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820319120" />
      <property role="20kJfa" value="feasibility" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" to="rih5:4P1t5ufdljR" resolve="FactorRating" />
    </node>
    <node concept="1TJgyj" id="4P1t5ufd$mh" role="1TKVEi">
      <property role="IQ2ns" value="5566858533820319121" />
      <property role="20kJfa" value="threatClass" />
      <ref role="20lvS9" to="rih5:4P1t5ufdlkj" resolve="ThreatClass" />
    </node>
    <node concept="PrWs8" id="4P1t5ufd$mj" role="PzmwI">
      <ref role="PrY4T" to="rih5:4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
    <node concept="PrWs8" id="4P1t5ufd$mk" role="PzmwI">
      <ref role="PrY4T" to="rih5:4P1t5ufdlkz" resolve="IAttackLeaf" />
    </node>
    <node concept="1TJgyj" id="5lPV9AggsdD" role="1TKVEi">
      <property role="IQ2ns" value="6158088209793401705" />
      <property role="20kJfa" value="mitigatedBy" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" to="rih5:5lPV9Aggsdo" resolve="MitigationNode" />
    </node>
  </node>
</model>

