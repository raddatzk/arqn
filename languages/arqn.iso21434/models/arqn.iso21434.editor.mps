<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:752209f9-52bd-4d98-aba4-cca11934cddf(arqn.iso21434.editor)">
  <persistence version="9" />
  <languages>
    <use id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor" version="15" />
    <use id="aee9cad2-acd4-4608-aef2-0004f6a1cdbd" name="jetbrains.mps.lang.actions" version="4" />
    <devkit ref="fbc25dd2-5da4-483a-8b19-70928e1b62d7(jetbrains.mps.devkit.general-purpose)" />
  </languages>
  <imports>
    <import index="xjew" ref="r:14b59916-7546-489c-8cd9-19fc809d4ffe(arqn.core.editor)" />
    <import index="i46" ref="r:e7528c07-9269-4cb9-aa27-6595d79e759d(arqn.iso21434.structure)" />
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" />
  </imports>
  <registry>
    <language id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor">
      <concept id="1071666914219" name="jetbrains.mps.lang.editor.structure.ConceptEditorDeclaration" flags="ig" index="24kQdi" />
      <concept id="1140524381322" name="jetbrains.mps.lang.editor.structure.CellModel_ListWithRole" flags="ng" index="2czfm3">
        <property id="1140524450557" name="separatorText" index="2czwfO" />
        <child id="1140524464360" name="cellLayout" index="2czzBx" />
        <child id="1140524464359" name="emptyCellModel" index="2czzBI" />
      </concept>
      <concept id="1237303669825" name="jetbrains.mps.lang.editor.structure.CellLayout_Indent" flags="nn" index="l2Vlx" />
      <concept id="1237307900041" name="jetbrains.mps.lang.editor.structure.IndentLayoutIndentStyleClassItem" flags="ln" index="lj46D" />
      <concept id="1237385578942" name="jetbrains.mps.lang.editor.structure.IndentLayoutOnNewLineStyleClassItem" flags="ln" index="pVoyu" />
      <concept id="1080736578640" name="jetbrains.mps.lang.editor.structure.BaseEditorComponent" flags="ig" index="2wURMF">
        <child id="1080736633877" name="cellModel" index="2wV5jI" />
      </concept>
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
      <concept id="1088013125922" name="jetbrains.mps.lang.editor.structure.CellModel_RefCell" flags="sg" stub="730538219795941030" index="1iCGBv">
        <child id="1088186146602" name="editorComponent" index="1sWHZn" />
      </concept>
      <concept id="1088185857835" name="jetbrains.mps.lang.editor.structure.InlineEditorComponent" flags="ig" index="1sVBvm" />
      <concept id="1139848536355" name="jetbrains.mps.lang.editor.structure.CellModel_WithRole" flags="ng" index="1$h60E">
        <property id="1214560368769" name="emptyNoTargetText" index="39s7Ar" />
        <property id="1139852716018" name="noTargetText" index="1$x2rV" />
        <property id="1140017977771" name="readOnly" index="1Intyy" />
        <reference id="1140103550593" name="relationDeclaration" index="1NtTu8" />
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
      <concept id="1166049232041" name="jetbrains.mps.lang.editor.structure.AbstractComponent" flags="ng" index="1XWOmA">
        <reference id="1166049300910" name="conceptDeclaration" index="1XX52x" />
      </concept>
    </language>
  </registry>
  <node concept="24kQdi" id="4k0ISXwuJx5">
    <ref role="1XX52x" to="i46:4P1t5ufd$m7" resolve="AttackStep" />
    <node concept="3EZMnI" id="5lPV9AggIAW" role="2wV5jI">
      <node concept="l2Vlx" id="5lPV9AggIAX" role="2iSdaV" />
      <node concept="3F0ifn" id="5lPV9AggIAY" role="3EZMnx">
        <property role="3F0ifm" value="attack step" />
        <node concept="Vb9p2" id="5lPV9AggIAZ" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="5lPV9AggIB0" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="5lPV9AggIB1" role="3EZMnx">
        <ref role="PMmxG" to="xjew:4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="PMmxH" id="5lPV9AggIB2" role="3EZMnx">
        <ref role="PMmxG" to="xjew:4k0ISXw$OXj" resolve="ComputedResult" />
      </node>
      <node concept="PMmxH" id="5lPV9AggIB3" role="3EZMnx">
        <ref role="PMmxG" to="xjew:mz$RT1LK5I" resolve="ComputedRating" />
      </node>
      <node concept="3F0ifn" id="5lPV9AggIB4" role="3EZMnx">
        <property role="3F0ifm" value="threat class" />
        <node concept="pVoyu" id="5lPV9AggIB5" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="5lPV9AggIB6" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="5lPV9AggIB7" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="5lPV9AggIB8" role="3EZMnx">
        <ref role="1NtTu8" to="i46:4P1t5ufd$mh" resolve="threatClass" />
        <node concept="1sVBvm" id="5lPV9AggIB9" role="1sWHZn">
          <node concept="3F0A7n" id="5lPV9AggIBa" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="5lPV9AggIBb" role="3EZMnx">
        <property role="3F0ifm" value="acts on" />
        <node concept="pVoyu" id="5lPV9AggIBc" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="5lPV9AggIBd" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="5lPV9AggIBe" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="5lPV9AggIBf" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="i46:4P1t5ufd$me" resolve="actsOn" />
        <node concept="l2Vlx" id="5lPV9AggIBh" role="2czzBx" />
        <node concept="3F0ifn" id="5lPV9AggIBi" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="5lPV9AggIBj" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="5lPV9AggIBk" role="3EZMnx">
        <property role="3F0ifm" value="refined by" />
        <node concept="pVoyu" id="5lPV9AggIBl" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="5lPV9AggIBm" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="5lPV9AggIBn" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F1sOY" id="5lPV9AggIBo" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="i46:4P1t5ufd$mf" resolve="refinedBy" />
      </node>
      <node concept="3F0ifn" id="5lPV9AggIBp" role="3EZMnx">
        <property role="3F0ifm" value="feasibility" />
        <node concept="pVoyu" id="5lPV9AggIBq" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="5lPV9AggIBr" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="5lPV9AggIBs" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="5lPV9AggIBt" role="3EZMnx">
        <property role="2czwfO" value=" ·" />
        <ref role="1NtTu8" to="i46:4P1t5ufd$mg" resolve="feasibility" />
        <node concept="l2Vlx" id="5lPV9AggIBv" role="2czzBx" />
        <node concept="3F0ifn" id="5lPV9AggIBw" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="5lPV9AggIBx" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="5lPV9AggIBy" role="3EZMnx">
        <property role="3F0ifm" value="mitigated by" />
        <node concept="pVoyu" id="5lPV9AggIBz" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="5lPV9AggIB$" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="5lPV9AggIB_" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F1sOY" id="5lPV9AggIBA" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="i46:5lPV9AggsdD" resolve="mitigatedBy" />
      </node>
      <node concept="3F0ifn" id="5lPV9AggIBB" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="5lPV9AggIBC" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4k0ISXwuJxG">
    <ref role="1XX52x" to="i46:4P1t5ufd$m6" resolve="ThreatScenario" />
    <node concept="3EZMnI" id="mz$RT1LY2p" role="2wV5jI">
      <node concept="l2Vlx" id="mz$RT1LY2q" role="2iSdaV" />
      <node concept="3F0ifn" id="mz$RT1LY2r" role="3EZMnx">
        <property role="3F0ifm" value="threat scenario" />
        <node concept="Vb9p2" id="mz$RT1LY2s" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="mz$RT1LY2t" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="mz$RT1LY2u" role="3EZMnx">
        <ref role="PMmxG" to="xjew:4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="PMmxH" id="mz$RT1LY2v" role="3EZMnx">
        <ref role="PMmxG" to="xjew:4k0ISXw$OXj" resolve="ComputedResult" />
      </node>
      <node concept="PMmxH" id="mz$RT1LY2w" role="3EZMnx">
        <ref role="PMmxG" to="xjew:mz$RT1LK5I" resolve="ComputedRating" />
      </node>
      <node concept="3F0ifn" id="mz$RT1LY2x" role="3EZMnx">
        <property role="3F0ifm" value="threat class" />
        <node concept="pVoyu" id="mz$RT1LY2y" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="mz$RT1LY2z" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="mz$RT1LY2$" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="mz$RT1LY2_" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="i46:4P1t5ufd$mb" resolve="threatClass" />
        <node concept="1sVBvm" id="mz$RT1LY2A" role="1sWHZn">
          <node concept="3F0A7n" id="mz$RT1LY2B" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="3V6KUF7Gh3D" role="3EZMnx">
        <property role="3F0ifm" value="based on" />
        <node concept="pVoyu" id="3V6KUF7Gh3E" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="3V6KUF7Gh3F" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="3V6KUF7Gh3G" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="3V6KUF7Gh3J" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="i46:3V6KUF7DBom" resolve="basedOn" />
        <node concept="1sVBvm" id="3V6KUF7Gh3K" role="1sWHZn">
          <node concept="3F0A7n" id="3V6KUF7Gh3L" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="mz$RT1LY2C" role="3EZMnx">
        <property role="3F0ifm" value="acts on" />
        <node concept="pVoyu" id="mz$RT1LY2D" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="mz$RT1LY2E" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="mz$RT1LY2F" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="mz$RT1LY2G" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="i46:4P1t5ufd$m8" resolve="actsOn" />
        <node concept="l2Vlx" id="mz$RT1LY2I" role="2czzBx" />
        <node concept="3F0ifn" id="mz$RT1LY2J" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="mz$RT1LY2K" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="mz$RT1LY2L" role="3EZMnx">
        <property role="3F0ifm" value="consequences" />
        <node concept="pVoyu" id="mz$RT1LY2M" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="mz$RT1LY2N" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="mz$RT1LY2O" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="mz$RT1LY2P" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="i46:4P1t5ufd$m9" resolve="consequences" />
        <node concept="l2Vlx" id="mz$RT1LY2R" role="2czzBx" />
        <node concept="3F0ifn" id="mz$RT1LY2S" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="mz$RT1LY2T" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="mz$RT1LY2U" role="3EZMnx">
        <property role="3F0ifm" value="threatened by" />
        <node concept="pVoyu" id="mz$RT1LY2V" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="mz$RT1LY2W" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="mz$RT1LY2X" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F1sOY" id="mz$RT1LY2Y" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="i46:4P1t5ufd$ma" resolve="threatenedBy" />
      </node>
      <node concept="3F0ifn" id="mz$RT1LY2Z" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="mz$RT1LY30" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
</model>

