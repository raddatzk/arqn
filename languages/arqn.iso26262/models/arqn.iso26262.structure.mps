<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:db300c06-3ea0-416a-9758-054a5cdfae4a(arqn.iso26262.structure)">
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
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="1TIwiD" id="2uxdgB01HsL">
    <property role="EcuMT" value="2855621954722256689" />
    <property role="TrG5h" value="OperationalSituation" />
    <property role="34LRSv" value="operational situation" />
    <property role="R4oN_" value="A situation the item is used in, rated with its exposure (ISO 26262)" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="2uxdgB01HsN" role="1TKVEi">
      <property role="IQ2ns" value="2855621954722256691" />
      <property role="20kJfa" value="rating" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" to="rih5:4P1t5ufdljR" resolve="FactorRating" />
    </node>
    <node concept="PrWs8" id="2uxdgB01HsO" role="PzmwI">
      <ref role="PrY4T" to="rih5:4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
  </node>
  <node concept="1TIwiD" id="2uxdgB01HsM">
    <property role="EcuMT" value="2855621954722256690" />
    <property role="TrG5h" value="HazardousEvent" />
    <property role="34LRSv" value="hazardous event" />
    <property role="R4oN_" value="A hazard in an operational situation, rated with controllability; severity through its consequences (ISO 26262)" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="2uxdgB01HsP" role="1TKVEi">
      <property role="IQ2ns" value="2855621954722256693" />
      <property role="20kJfa" value="actsOn" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" to="rih5:4P1t5ufdljC" resolve="AssetRef" />
    </node>
    <node concept="1TJgyj" id="2uxdgB01HsQ" role="1TKVEi">
      <property role="IQ2ns" value="2855621954722256694" />
      <property role="20kJfa" value="rating" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" to="rih5:4P1t5ufdljR" resolve="FactorRating" />
    </node>
    <node concept="1TJgyj" id="2uxdgB01HsR" role="1TKVEi">
      <property role="IQ2ns" value="2855621954722256695" />
      <property role="20kJfa" value="consequences" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" to="rih5:4P1t5ufdljF" resolve="ConsequenceRef" />
    </node>
    <node concept="1TJgyj" id="2uxdgB01HsS" role="1TKVEi">
      <property role="IQ2ns" value="2855621954722256696" />
      <property role="20kJfa" value="situation" />
      <ref role="20lvS9" node="2uxdgB01HsL" resolve="OperationalSituation" />
    </node>
    <node concept="PrWs8" id="2uxdgB01HsT" role="PzmwI">
      <ref role="PrY4T" to="rih5:4P1t5ufdlkt" resolve="IArqnRoot" />
    </node>
    <node concept="PrWs8" id="2uxdgB01HsU" role="PzmwI">
      <ref role="PrY4T" to="rih5:4P1t5ufdlkx" resolve="IThreat" />
    </node>
  </node>
</model>

