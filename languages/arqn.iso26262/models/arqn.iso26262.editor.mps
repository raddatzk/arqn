<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:9e670c38-bc11-4b5b-b0a3-19472b7ed6e9(arqn.iso26262.editor)">
  <persistence version="9" />
  <languages>
    <use id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor" version="15" />
    <use id="aee9cad2-acd4-4608-aef2-0004f6a1cdbd" name="jetbrains.mps.lang.actions" version="4" />
    <devkit ref="fbc25dd2-5da4-483a-8b19-70928e1b62d7(jetbrains.mps.devkit.general-purpose)" />
  </languages>
  <imports>
    <import index="xjew" ref="r:14b59916-7546-489c-8cd9-19fc809d4ffe(arqn.core.editor)" />
    <import index="ew6k" ref="r:db300c06-3ea0-416a-9758-054a5cdfae4a(arqn.iso26262.structure)" />
    <import index="rih5" ref="r:51fbdd66-3e6e-4b27-b9df-8cf503f095fd(arqn.core.structure)" />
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
      <concept id="1106270571710" name="jetbrains.mps.lang.editor.structure.CellLayout_Vertical" flags="nn" index="2iRkQZ" />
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
      <concept id="1073390211982" name="jetbrains.mps.lang.editor.structure.CellModel_RefNodeList" flags="sg" stub="2794558372793454595" index="3F2HdR" />
      <concept id="1166049232041" name="jetbrains.mps.lang.editor.structure.AbstractComponent" flags="ng" index="1XWOmA">
        <reference id="1166049300910" name="conceptDeclaration" index="1XX52x" />
      </concept>
    </language>
  </registry>
  <node concept="24kQdi" id="2uxdgB01SSx">
    <ref role="1XX52x" to="ew6k:2uxdgB01HsM" resolve="HazardousEvent" />
    <node concept="3EZMnI" id="2uxdgB01SSy" role="2wV5jI">
      <node concept="l2Vlx" id="2uxdgB01SSz" role="2iSdaV" />
      <node concept="3F0ifn" id="2uxdgB01SS$" role="3EZMnx">
        <property role="3F0ifm" value="hazardous event" />
        <node concept="Vb9p2" id="2uxdgB01SS_" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="2uxdgB01SSA" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="2uxdgB01SSB" role="3EZMnx">
        <ref role="PMmxG" to="xjew:4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="PMmxH" id="2uxdgB01SSC" role="3EZMnx">
        <ref role="PMmxG" to="xjew:4k0ISXw$OXj" resolve="ComputedResult" />
      </node>
      <node concept="3F0ifn" id="2uxdgB01SSL" role="3EZMnx">
        <property role="3F0ifm" value="situation" />
        <node concept="pVoyu" id="2uxdgB01SSM" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="2uxdgB01SSN" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="2uxdgB01SSO" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="1iCGBv" id="2uxdgB01SSP" role="3EZMnx">
        <property role="1$x2rV" value="–" />
        <property role="39s7Ar" value="true" />
        <ref role="1NtTu8" to="ew6k:2uxdgB01HsS" resolve="situation" />
        <node concept="1sVBvm" id="2uxdgB01SSQ" role="1sWHZn">
          <node concept="3F0A7n" id="2uxdgB01SSR" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="2uxdgB01SSD" role="3EZMnx">
        <property role="3F0ifm" value="acts on" />
        <node concept="pVoyu" id="2uxdgB01SSE" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="2uxdgB01SSF" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="2uxdgB01SSG" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="2uxdgB01SSH" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="ew6k:2uxdgB01HsP" resolve="actsOn" />
        <node concept="3F0ifn" id="2uxdgB01SSI" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="2uxdgB01SSJ" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="l2Vlx" id="2uxdgB01SSK" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="2uxdgB01ST0" role="3EZMnx">
        <property role="3F0ifm" value="rating" />
        <node concept="pVoyu" id="2uxdgB01ST1" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="2uxdgB01ST2" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="2uxdgB01ST3" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="2uxdgB01ST4" role="3EZMnx">
        <ref role="1NtTu8" to="ew6k:2uxdgB01HsQ" resolve="rating" />
        <node concept="3F0ifn" id="2uxdgB01ST5" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="2uxdgB01ST6" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="2iRkQZ" id="2uxdgB01ST7" role="2czzBx" />
        <node concept="pVoyu" id="2uxdgB01ST8" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="2uxdgB01ST9" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="2uxdgB01SSS" role="3EZMnx">
        <property role="3F0ifm" value="consequences" />
        <node concept="pVoyu" id="2uxdgB01SST" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="2uxdgB01SSU" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="2uxdgB01SSV" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="2uxdgB01SSW" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="ew6k:2uxdgB01HsR" resolve="consequences" />
        <node concept="3F0ifn" id="2uxdgB01SSX" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="2uxdgB01SSY" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="l2Vlx" id="2uxdgB01SSZ" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="2uxdgB01STa" role="3EZMnx">
        <node concept="pVoyu" id="2uxdgB01STb" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="2uxdgB020rN">
    <ref role="1XX52x" to="ew6k:2uxdgB01HsL" resolve="OperationalSituation" />
    <node concept="3EZMnI" id="2uxdgB020rO" role="2wV5jI">
      <node concept="l2Vlx" id="2uxdgB020rP" role="2iSdaV" />
      <node concept="3F0ifn" id="2uxdgB020rQ" role="3EZMnx">
        <property role="3F0ifm" value="operational situation" />
        <node concept="Vb9p2" id="2uxdgB020rR" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
        <node concept="VechU" id="2uxdgB020rS" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="PMmxH" id="2uxdgB020rT" role="3EZMnx">
        <ref role="PMmxG" to="xjew:4k0ISXwtF3X" resolve="ElementHeader" />
      </node>
      <node concept="3F0ifn" id="2uxdgB020sa" role="3EZMnx">
        <property role="3F0ifm" value="rating" />
        <node concept="pVoyu" id="2uxdgB020sb" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="2uxdgB020sc" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="2uxdgB020sd" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F2HdR" id="2uxdgB020se" role="3EZMnx">
        <ref role="1NtTu8" to="ew6k:2uxdgB01HsN" resolve="rating" />
        <node concept="3F0ifn" id="2uxdgB020sf" role="2czzBI">
          <property role="ilYzB" value="–" />
          <node concept="VPxyj" id="2uxdgB020sg" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="2iRkQZ" id="2uxdgB020sh" role="2czzBx" />
        <node concept="pVoyu" id="2uxdgB020si" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="2uxdgB020sj" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="2uxdgB020ss" role="3EZMnx">
        <node concept="pVoyu" id="2uxdgB020st" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
</model>

