unit ufrmAssignSKUtoLocation;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxCurrencyEdit, cxTextEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Vcl.ComCtrls, Vcl.ToolWin, System.Actions, Vcl.ActnList, JvExControls,
  JvLabel, JvDBControls, cxMemo, cxCalendar, Vcl.Menus, System.Types,
  cxContainer, cxProgressBar, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, cxGridExportLink,
  System.UITypes, System.StrUtils, dxBarBuiltInMenu, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxDBLookupComboBox, cxVariants, cxDataUtils, dxUIAClasses,
  Vcl.StdCtrls, cxButtons, dxmdaset, frxClass, frxDBSet, frCoreClasses;

type
  TfrmAssignSKUtoLocation = class(TForm)
    pnlToolBar: TPanel;
    datLocations: TFDQuery;
    datSSSKUs: TFDQuery;
    dsLocations: TDataSource;
    dsSSSKUs: TDataSource;
    pnlLocations: TJvCaptionPanel;
    pnlSKUs: TJvCaptionPanel;
    tvLocations: TcxGridDBTableView;
    lvLocations: TcxGridLevel;
    grdLocations: TcxGrid;
    tvSSSKUs: TcxGridDBTableView;
    lvSSSKUs: TcxGridLevel;
    grdSKUs: TcxGrid;
    tvLocationsID: TcxGridDBColumn;
    tvLocationsRoomID: TcxGridDBColumn;
    tvLocationsWallID: TcxGridDBColumn;
    tvLocationsSectionID: TcxGridDBColumn;
    tvLocationsSlotID: TcxGridDBColumn;
    tvLocationsRoomTypeID: TcxGridDBColumn;
    tvLocationsRoomType: TcxGridDBColumn;
    tvLocationsRoomName: TcxGridDBColumn;
    tvLocationsDirectionID: TcxGridDBColumn;
    tvLocationsWall: TcxGridDBColumn;
    tvLocationsWallName: TcxGridDBColumn;
    tvLocationsWallDirection: TcxGridDBColumn;
    tvLocationsSectionTypeID: TcxGridDBColumn;
    tvLocationsSection: TcxGridDBColumn;
    tvLocationsSectionType: TcxGridDBColumn;
    tvLocationsDesignationID: TcxGridDBColumn;
    tvLocationsDesignation: TcxGridDBColumn;
    tvLocationsSlot: TcxGridDBColumn;
    tvLocationsLocationID: TcxGridDBColumn;
    tvLocationsSKUID: TcxGridDBColumn;
    tvSSSKUsCompanyName: TcxGridDBColumn;
    tvSSSKUsMaterialTypeID: TcxGridDBColumn;
    tvSSSKUsProductName: TcxGridDBColumn;
    tvSSSKUsDescription: TcxGridDBColumn;
    tvSSSKUsBrochure: TcxGridDBColumn;
    tvSSSKUsWebSite: TcxGridDBColumn;
    tvSSSKUsID: TcxGridDBColumn;
    tvSSSKUsProductID: TcxGridDBColumn;
    tvSSSKUsVendorID: TcxGridDBColumn;
    tvSSSKUsFinishID: TcxGridDBColumn;
    tvSSSKUsPatternTypeID: TcxGridDBColumn;
    tvSSSKUsBookMatchID: TcxGridDBColumn;
    tvSSSKUsComments: TcxGridDBColumn;
    tvSSSKUsLength: TcxGridDBColumn;
    tvSSSKUsWidth: TcxGridDBColumn;
    tvSSSKUsThickness: TcxGridDBColumn;
    tvSSSKUsWasteFactor: TcxGridDBColumn;
    tvSSSKUsDiscontinued: TcxGridDBColumn;
    tvSSSKUsBookMatch: TcxGridDBColumn;
    tvSSSKUsFinish: TcxGridDBColumn;
    tvSSSKUsMaterialType: TcxGridDBColumn;
    tvSSSKUsPattern: TcxGridDBColumn;
    tvSSSKUsSlabCost: TcxGridDBColumn;
    tvSSSKUsSQFTCost: TcxGridDBColumn;
    tvSSSKUsExpireDate: TcxGridDBColumn;
    tvSSSKUsVendor: TcxGridDBColumn;
    tvSSSKUsProductLine: TcxGridDBColumn;
    tvSSSKUsLocationID: TcxGridDBColumn;
    Splitter1: TSplitter;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pmLocations: TPopupMenu;
    Clear1: TMenuItem;
    datSKULocations: TFDQuery;
    ToolButton2: TToolButton;
    ToolBar2: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton4: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton7: TToolButton;
    btnExcelLocations: TToolButton;
    ToolButton8: TToolButton;
    SaveDialog1: TSaveDialog;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxGridPopupMenu2: TcxGridPopupMenu;
    lvTLSKUs: TcxGridLevel;
    tvTLSKUs: TcxGridDBTableView;
    datTLSKUs: TFDQuery;
    dsTLSKUs: TDataSource;
    tvTLSKUsCompanyName: TcxGridDBColumn;
    tvTLSKUsMaterialTypeID: TcxGridDBColumn;
    tvTLSKUsProductName: TcxGridDBColumn;
    tvTLSKUsDescription: TcxGridDBColumn;
    tvTLSKUsBrochure: TcxGridDBColumn;
    tvTLSKUsWebSite: TcxGridDBColumn;
    tvTLSKUsID: TcxGridDBColumn;
    tvTLSKUsProductID: TcxGridDBColumn;
    tvTLSKUsVendorID: TcxGridDBColumn;
    tvTLSKUsFinishID: TcxGridDBColumn;
    tvTLSKUsShapeID: TcxGridDBColumn;
    tvTLSKUsComments: TcxGridDBColumn;
    tvTLSKUsLength: TcxGridDBColumn;
    tvTLSKUsWidth: TcxGridDBColumn;
    tvTLSKUsThickness: TcxGridDBColumn;
    tvTLSKUsWasteFactor: TcxGridDBColumn;
    tvTLSKUsDiscontinued: TcxGridDBColumn;
    tvTLSKUsShape: TcxGridDBColumn;
    tvTLSKUsFinish: TcxGridDBColumn;
    tvTLSKUsMaterialType: TcxGridDBColumn;
    tvTLSKUsSlabCost: TcxGridDBColumn;
    tvTLSKUsSQFTCost: TcxGridDBColumn;
    tvTLSKUsExpireDate: TcxGridDBColumn;
    tvTLSKUsVendor: TcxGridDBColumn;
    tvTLSKUsProductLine: TcxGridDBColumn;
    tvTLSKUsLocationID: TcxGridDBColumn;
    tvSSSKUsProductLineID: TcxGridDBColumn;
    tvTLSKUsProductLineID: TcxGridDBColumn;
    tvLocationsProductLineID: TcxGridDBColumn;
    tvLocationsProductLine: TcxGridDBColumn;
    qryProductLine: TFDQuery;
    dsProductLine: TDataSource;
    tvTLSKUsColor: TcxGridDBColumn;
    lvWDSKUs: TcxGridLevel;
    tvWDSKUs: TcxGridDBTableView;
    lvCPSKUs: TcxGridLevel;
    tvCPSKUs: TcxGridDBTableView;
    datWDSKUs: TFDQuery;
    dsWDSKUs: TDataSource;
    datCPSKUs: TFDQuery;
    dsCPSKUs: TDataSource;
    tvWDSKUsID: TcxGridDBColumn;
    tvWDSKUsProductLine: TcxGridDBColumn;
    tvWDSKUsVendor: TcxGridDBColumn;
    tvWDSKUsSpecies: TcxGridDBColumn;
    tvWDSKUsProductName: TcxGridDBColumn;
    tvWDSKUsSizing: TcxGridDBColumn;
    tvWDSKUsMaxLength: TcxGridDBColumn;
    tvWDSKUsMinLength: TcxGridDBColumn;
    tvWDSKUsWidth: TcxGridDBColumn;
    tvCPSKUsID: TcxGridDBColumn;
    tvCPSKUsProductLine: TcxGridDBColumn;
    tvCPSKUsVendor: TcxGridDBColumn;
    tvCPSKUsMaterialType: TcxGridDBColumn;
    tvCPSKUsConstructionType: TcxGridDBColumn;
    tvCPSKUsProductName: TcxGridDBColumn;
    tvCPSKUsCollection: TcxGridDBColumn;
    tvCPSKUsPricingGroup: TcxGridDBColumn;
    tvCPSKUsColor: TcxGridDBColumn;
    tvCPSKUsShape: TcxGridDBColumn;
    tvCPSKUsLength: TcxGridDBColumn;
    tvCPSKUsWidth: TcxGridDBColumn;
    tvLocationsProductName: TcxGridDBColumn;
    tvLocationsCompanyName: TcxGridDBColumn;
    tvSSSKUsHasLocation: TcxGridDBColumn;
    tvTLSKUsHasLocation: TcxGridDBColumn;
    tvWDSKUsHasLocation: TcxGridDBColumn;
    tvCPSKUsHasLocation: TcxGridDBColumn;
    pnlProductsToolBar: TPanel;
    ToolBar3: TToolBar;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton3: TToolButton;
    btnExcelSKUs: TToolButton;
    ToolButton6: TToolButton;
    btnPrintLabels: TcxButton;
    mSSLabels: TdxMemData;
    mSSLabelsLocationID: TIntegerField;
    mSSLabelsProductLine: TStringField;
    mSSLabelsVendor: TStringField;
    mSSLabelsProductName: TStringField;
    mSSLabelsMaterialType: TStringField;
    mSSLabelsFinish: TStringField;
    mSSLabelsSKUID: TIntegerField;
    mSSLabelsLength: TFloatField;
    mSSLabelsWidth: TFloatField;
    mSSLabelsThickness: TStringField;
    mSSLabelsRoomName: TStringField;
    mSSLabelsWallName: TStringField;
    mSSLabelsWallDirection: TStringField;
    mSSLabelsSection: TStringField;
    mSSLabelsSlot: TStringField;
    mSSLabelsSize: TStringField;
    mSSLabelsLocation: TStringField;
    dsSSLabels: TDataSource;
    mTLLabels: TdxMemData;
    mTLLabelsSKUID: TIntegerField;
    mTLLabelsLocationID: TIntegerField;
    mTLLabelsProductLine: TStringField;
    mTLLabelsVendor: TStringField;
    mTLLabelsProductName: TStringField;
    mTLLabelsMaterialType: TStringField;
    mTLLabelsColor: TStringField;
    mTLLabelsFinish: TStringField;
    mTLLabelsMosaic: TStringField;
    mTLLabelsShape: TStringField;
    mTLLabelsLength: TFloatField;
    mTLLabelsWidth: TFloatField;
    mTLLabelsWallOnly: TStringField;
    mTLLabelsRoomName: TStringField;
    mTLLabelsWallName: TStringField;
    mTLLabelsWallDirection: TStringField;
    mTLLabelsSection: TIntegerField;
    mTLLabelsSlot: TFloatField;
    mTLLabelsSize: TStringField;
    mTLLabelsLocation: TStringField;
    dsTLLabels: TDataSource;
    mWDLabels: TdxMemData;
    mWDLabelsLocationID: TIntegerField;
    mWDLabelsSKUID: TIntegerField;
    mWDLabelsProductLine: TStringField;
    mWDLabelsVendor: TStringField;
    mWDLabelsCollection: TStringField;
    mWDLabelsProductName: TStringField;
    mWDLabelsSpecies: TStringField;
    mWDLabelsFinish: TStringField;
    mWDLabelsSize: TStringField;
    mWDLabelsLocation: TStringField;
    mWDLabelsSizing: TStringField;
    mWDLabelsMinLength: TFloatField;
    mWDLabelsMaxLength: TFloatField;
    mWDLabelsWidth: TFloatField;
    mWDLabelsRoomName: TStringField;
    mWDLabelsWallName: TStringField;
    mWDLabelsWallDirection: TStringField;
    mWDLabelsSection: TIntegerField;
    mWDLabelsSlot: TFloatField;
    dsWDLabels: TDataSource;
    mCPLabels: TdxMemData;
    mCPLabelsLocationID: TIntegerField;
    mCPLabelsSKUID: TIntegerField;
    mCPLabelsProductLine: TStringField;
    mCPLabelsVendor: TStringField;
    mCPLabelsProductName: TStringField;
    mCPLabelsMaterialType: TStringField;
    mCPLabelsColor: TStringField;
    mCPLabelsConstructionType: TStringField;
    mCPLabelsLocation: TStringField;
    mCPLabelsRoomName: TStringField;
    mCPLabelsWallName: TStringField;
    mCPLabelsWallDirection: TStringField;
    mCPLabelsSection: TIntegerField;
    mCPLabelsSlot: TFloatField;
    dsCPLabels: TDataSource;
    frxSSLocationLabels: TfrxReport;
    dsSSLocationLabels: TfrxDBDataset;
    frxTLLocationLabels: TfrxReport;
    dsTLLocationLabels: TfrxDBDataset;
    frxWDLocationLabels: TfrxReport;
    dsWDLocationLabels: TfrxDBDataset;
    frxCPLocationLabels: TfrxReport;
    dsCPLocationLabels: TfrxDBDataset;
    tvTLSKUsMosaic: TcxGridDBColumn;
    tvWDSKUsLocationID: TcxGridDBColumn;
    tvWDSKUsCollection: TcxGridDBColumn;
    tvWDSKUsFinishAttribute: TcxGridDBColumn;
    mWDLabelsFinishAttribute: TStringField;
    tvWDSKUsRoomName: TcxGridDBColumn;
    tvWDSKUsWallDirection: TcxGridDBColumn;
    tvWDSKUsSection: TcxGridDBColumn;
    tvWDSKUsSlot: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvLocationsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSSSKUsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvSSSKUsStartDrag(Sender: TObject; var DragObject: TDragObject);
    procedure tvLocationsDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure tvLocationsDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure tvLocationsStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure btnSaveClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnExcelLocationsClick(Sender: TObject);
    procedure btnExcelSKUsClick(Sender: TObject);
    procedure tvSSSKUsStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvSSSKUsProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvLocationsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTLSKUsStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure grdSKUsActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure btnPrintLabelsClick(Sender: TObject);
  private
    FLocationID: integer;
    FUserID: String;
    ClickPoint: TPoint;
    procedure SaveSKULocations;
    procedure PrintLabels(const aProductLine: String);
    { Private declarations }
  public
    { Public declarations }
    property LocationID: integer read FLocationID write FLocationID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmAssignSKUtoLocation: TfrmAssignSKUtoLocation;

implementation

{$R *.dfm}

uses udmShowroomLocations, uGridOperations, ugasBinder;

type
  // A custom DragObject - our controls require it to be inherited from TDragControlObject
  // ot better from TcxDragControlObject (cxControls.pas) that is derived from TDragControlObject
  TcxDragCellControlObject = class(TcxDragControlObject)
  public
    DragRecord: Integer;
    DragItem: Integer;
    // You may also wish to replace these properties by a single one - to store the cell value
    // in the DragControl, instead of fetching in in the target control's OnDragDrop event handler
    // e.g.   DragValue: Variant;
  end;

procedure TfrmAssignSKUtoLocation.acCancelExecute(Sender: TObject);
begin
  datLocations.Cancel;
  if datLocations.ChangeCount > 0 then datLocations.CancelUpdates;
end;

procedure TfrmAssignSKUtoLocation.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datLocations.Active and ((datLocations.State in [dsEdit]) or (datLocations.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAssignSKUtoLocation.btnExcelLocationsClick(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdLocations, False, True, True, 'xls');
  end;
end;

procedure TfrmAssignSKUtoLocation.btnExcelSKUsClick(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdSKUs, False, True, True, 'xls');
  end;
end;

procedure TfrmAssignSKUtoLocation.btnPrintLabelsClick(Sender: TObject);
var
  sLabels: String;
begin
  inherited;
  if ContainsText(TcxButton(Sender).Caption,'Solid') then sLabels := 'SolidSurface';
  if ContainsText(TcxButton(Sender).Caption,'Tile') then sLabels := 'Tile';
  if ContainsText(TcxButton(Sender).Caption,'Wood') then sLabels := 'Wood';
  if ContainsText(TcxButton(Sender).Caption,'Carpet') then sLabels := 'Carpet';

  PrintLabels(sLabels);
end;

procedure TfrmAssignSKUtoLocation.btnSaveClick(Sender: TObject);
begin
  SaveSKULocations;
  datLocations.Cancel;
  if datLocations.ChangeCount > 0 then datLocations.CancelUpdates;
  datLocations.Close;
  datLocations.Open();
  datSSSKUs.Close;
  datSSSKUs.Open();
  datTLSKUs.Close;
  datTLSKUs.Open();
end;

procedure TfrmAssignSKUtoLocation.Clear1Click(Sender: TObject);
var
  iRecordID, iLocationID: integer;
begin
  if tvLocations.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvLocations.Controller.SelectedRecords[0].RecordIndex;
  iLocationID := StrToIntDef(VarToStr(tvLocations.DataController.GetValue(iRecordID, tvLocationsID.Index)),0);
  if datLocations.Locate('ID',iLocationID,[]) then
  begin
    datLocations.Edit;
    datLocations.FieldByName('SKUID').Clear;
    datLocations.FieldByName('ProductLineID').Clear;
    datLocations.Post;
  end;
end;

procedure TfrmAssignSKUtoLocation.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datLocations.State in [dsEdit] then datLocations.Post;
  if datLocations.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveSKULocations;
      datLocations.Cancel;
      if datLocations.ChangeCount > 0 then datLocations.CancelUpdates;
      datLocations.Close;
      datSSSKUs.Close;
      datTLSKUs.Close;
    end;
  end;
end;

procedure TfrmAssignSKUtoLocation.FormShow(Sender: TObject);
begin
  btnPrintLabels.Colors.Default := gasBinder.stySolidSurface.Color;

  qryProductLine.Close;
  qryProductLine.Open();

  datLocations.Close;
  datLocations.Open();
  datSSSKUs.Close;
  datSSSKUs.Open();
  datTLSKUs.Close;
  datTLSKUs.Open();
  datWDSKUs.Close;
  datWDSKUs.Open();
  datCPSKUs.Close;
  datCPSKUs.Open();

  SaveGridToRegistry(tvLocations);
  SaveGridToRegistry(tvSSSKUs);
  SaveGridToRegistry(tvTLSKUs);
  SaveGridToRegistry(tvWDSKUs);
  SaveGridToRegistry(tvCPSKUs);
end;

procedure TfrmAssignSKUtoLocation.grdSKUsActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  if ALevel = lvSSSKUs then
  begin
    btnPrintLabels.Caption := 'Print Solid Surface Labels';
    btnPrintLabels.Colors.Default := gasBinder.stySolidSurface.Color;
  end
  else
  if ALevel = lvTLSKUs then
  begin
    btnPrintLabels.Caption := 'Print Tile Labels';
    btnPrintLabels.Colors.Default := gasBinder.styTile.Color;
  end
  else
  if ALevel = lvWDSKUs then
  begin
    btnPrintLabels.Caption := 'Print Wood Labels';
    btnPrintLabels.Colors.Default := gasBinder.styWood.Color;
  end
  else
  if ALevel = lvCPSKUs then
  begin
    btnPrintLabels.Caption := 'Print Carpet Labels';
    btnPrintLabels.Colors.Default := gasBinder.styCarpet.Color;
  end;
end;

procedure TfrmAssignSKUtoLocation.PrintLabels(const aProductLine: String);
var
  iRow: integer;
begin
  if aProductLine = 'SolidSurface' then
  begin
    mSSLabels.Close;
    mSSLabels.Open;
    with tvSSSKUs.DataController do
    begin
      for iRow := 0 to FilteredRecordCount - 1 do
      begin
        mSSLabels.Insert;
        mSSLabels.FieldByName('SKUID').AsString := DisplayTexts[FilteredRecordIndex[iRow],1];
        mSSLabels.FieldByName('LocationID').AsString := DisplayTexts[FilteredRecordIndex[iRow],28];
        mSSLabels.FieldByName('ProductLine').AsString := DisplayTexts[FilteredRecordIndex[iRow],3];
        mSSLabels.FieldByName('Vendor').AsString := DisplayTexts[FilteredRecordIndex[iRow],5];
        mSSLabels.FieldByName('ProductName').AsString := DisplayTexts[FilteredRecordIndex[iRow],8];
        mSSLabels.FieldByName('MaterialType').AsString := DisplayTexts[FilteredRecordIndex[iRow],7];
        mSSLabels.FieldByName('Finish').AsString := DisplayTexts[FilteredRecordIndex[iRow], 17];
        mSSLabels.FieldByName('Length').AsString := DisplayTexts[FilteredRecordIndex[iRow], 19];
        mSSLabels.FieldByName('Width').AsString := DisplayTexts[FilteredRecordIndex[iRow], 18];
        mSSLabels.FieldByName('Thickness').AsString := DisplayTexts[FilteredRecordIndex[iRow], 21];
        mSSLabels.FieldByName('RoomName').AsString := '';
        mSSLabels.FieldByName('WallName').AsString := '';
        mSSLabels.FieldByName('WallDirection').AsString := '';
        mSSLabels.FieldByName('Section').AsString := '';
        mSSLabels.FieldByName('Slot').AsString := '';

        mSSLabels.FieldByName('Size').AsString :=
          DisplayTexts[FilteredRecordIndex[iRow], 19]+' x '+
           DisplayTexts[FilteredRecordIndex[iRow], 18]+' - '+
            DisplayTexts[FilteredRecordIndex[iRow], 21];

        mSSLabels.FieldByName('Location').AsString := '';
        mSSLabels.Post;
      end;
    end;
    if frxSSLocationLabels.PrepareReport then frxSSLocationLabels.ShowPreparedReport;
  end
  else
  if aProductLine = 'Tile' then
  begin
    mTLLabels.Close;
    mTLLabels.Open;
    with tvTLSKUs.DataController do
    begin
      for iRow := 0 to FilteredRecordCount - 1 do
      begin
        mTLLabels.Insert;
        mTLLabels.FieldByName('SKUID').AsString := DisplayTexts[FilteredRecordIndex[iRow],1];
        mTLLabels.FieldByName('LocationID').AsString := DisplayTexts[FilteredRecordIndex[iRow],26];
        mTLLabels.FieldByName('Vendor').AsString := DisplayTexts[FilteredRecordIndex[iRow],5];
        mTLLabels.FieldByName('ProductName').AsString := DisplayTexts[FilteredRecordIndex[iRow],8];
        mTLLabels.FieldByName('MaterialType').AsString := DisplayTexts[FilteredRecordIndex[iRow],7];
        mTLLabels.FieldByName('Color').AsString := DisplayTexts[FilteredRecordIndex[iRow], 28];
        mTLLabels.FieldByName('WallOnly').AsString := '';
        mTLLabels.FieldByName('Mosaic').AsString := DisplayTexts[FilteredRecordIndex[iRow], 16];
        mTLLabels.FieldByName('Finish').AsString := DisplayTexts[FilteredRecordIndex[iRow], 17];
        mTLLabels.FieldByName('Shape').AsString := DisplayTexts[FilteredRecordIndex[iRow], 23];
        mTLLabels.FieldByName('Length').AsString := DisplayTexts[FilteredRecordIndex[iRow], 19];
        mTLLabels.FieldByName('Width').AsString := DisplayTexts[FilteredRecordIndex[iRow], 18];
        mTLLabels.FieldByName('RoomName').AsString := '';
        mTLLabels.FieldByName('WallName').AsString := '';
        mTLLabels.FieldByName('WallDirection').AsString := '';
        mTLLabels.FieldByName('Section').AsString := '';
        mTLLabels.FieldByName('Slot').AsString := '';

        if ContainsText(DisplayTexts[FilteredRecordIndex[iRow], 16],'Mosaic') then
        begin
          mTLLabels.FieldByName('Size').AsString :=
            DisplayTexts[FilteredRecordIndex[iRow], 16]+' - '+
             DisplayTexts[FilteredRecordIndex[iRow], 23]+' - '+
              DisplayTexts[FilteredRecordIndex[iRow], 19]+' X '+
               DisplayTexts[FilteredRecordIndex[iRow], 18];
        end
        else
        begin
          mTLLabels.FieldByName('Size').AsString :=
             DisplayTexts[FilteredRecordIndex[iRow], 23]+' - '+
              DisplayTexts[FilteredRecordIndex[iRow], 19]+' X '+
               DisplayTexts[FilteredRecordIndex[iRow], 18];
        end;

        mTLLabels.FieldByName('Location').AsString := '';

        mTLLabels.FieldByName('Location').AsString :=
          DisplayTexts[FilteredRecordIndex[iRow],13]+', '+
           DisplayTexts[FilteredRecordIndex[iRow],14]+', '+
             DisplayTexts[FilteredRecordIndex[iRow],15]+', '+
              DisplayTexts[FilteredRecordIndex[iRow],16];

        mTLLabels.Post;
      end;
    end;
    if frxTLLocationLabels.PrepareReport then frxTLLocationLabels.ShowPreparedReport;
  end
  else
  if aProductLine = 'Wood' then
  begin
    mWDLabels.Close;
    mWDLabels.Open;
    with tvWDSKUs.DataController do
    begin
      for iRow := 0 to FilteredRecordCount - 1 do
      begin
        mWDLabels.Insert;
        mWDLabels.FieldByName('SKUID').AsString := DisplayTexts[FilteredRecordIndex[iRow],0];
        mWDLabels.FieldByName('LocationID').AsString := DisplayTexts[FilteredRecordIndex[iRow],10];
        mWDLabels.FieldByName('ProductLine').AsString := DisplayTexts[FilteredRecordIndex[iRow],1];
        mWDLabels.FieldByName('Vendor').AsString := DisplayTexts[FilteredRecordIndex[iRow],2];
        mWDLabels.FieldByName('Collection').AsString := DisplayTexts[FilteredRecordIndex[iRow],11];
        mWDLabels.FieldByName('ProductName').AsString := DisplayTexts[FilteredRecordIndex[iRow],4];
        mWDLabels.FieldByName('Species').AsString := DisplayTexts[FilteredRecordIndex[iRow],3];
        mWDLabels.FieldByName('Sizing').AsString := DisplayTexts[FilteredRecordIndex[iRow], 5];
        mWDLabels.FieldByName('MinLength').AsString := DisplayTexts[FilteredRecordIndex[iRow], 6];
        mWDLabels.FieldByName('MaxLength').AsString := DisplayTexts[FilteredRecordIndex[iRow], 7];
        mWDLabels.FieldByName('Width').AsString := DisplayTexts[FilteredRecordIndex[iRow], 8];
        mWDLabels.FieldByName('FinishAttribute').AsString := DisplayTexts[FilteredRecordIndex[iRow], 12];
        mWDLabels.FieldByName('RoomName').AsString := DisplayTexts[FilteredRecordIndex[iRow], 13];
        mWDLabels.FieldByName('WallDirection').AsString := DisplayTexts[FilteredRecordIndex[iRow], 14];
        mWDLabels.FieldByName('Section').AsString := DisplayTexts[FilteredRecordIndex[iRow], 15];
        mWDLabels.FieldByName('Slot').AsString := DisplayTexts[FilteredRecordIndex[iRow], 16];

        if ContainsText(DisplayTexts[FilteredRecordIndex[iRow], 5],'Various') then
        begin
          mWDLabels.FieldByName('Size').AsString :=
            'Varoius Length '+
             DisplayTexts[FilteredRecordIndex[iRow], 6]+' - '+
              DisplayTexts[FilteredRecordIndex[iRow], 7]+' , Width '+
               DisplayTexts[FilteredRecordIndex[iRow], 8];
        end
        else
        begin
          mWDLabels.FieldByName('Size').AsString :=
            'Exact - Length '+
              DisplayTexts[FilteredRecordIndex[iRow], 7]+', Width '+
               DisplayTexts[FilteredRecordIndex[iRow], 8];
        end;

        mWDLabels.FieldByName('Location').AsString :=
            DisplayTexts[FilteredRecordIndex[iRow],13]+', '+
             DisplayTexts[FilteredRecordIndex[iRow],14]+', '+
               DisplayTexts[FilteredRecordIndex[iRow],15]+', '+
                DisplayTexts[FilteredRecordIndex[iRow],16];

        mWDLabels.Post;
      end;
    end;
    if frxWDLocationLabels.PrepareReport then frxWDLocationLabels.ShowPreparedReport;
  end
  else
  if aProductLine = 'Carpet' then
  begin
    mCPLabels.Close;
    mCPLabels.Open;
    with tvCPSKUs.DataController do
    begin
      for iRow := 0 to FilteredRecordCount - 1 do
      begin
        mCPLabels.Insert;
        mCPLabels.FieldByName('SKUID').AsString := DisplayTexts[FilteredRecordIndex[iRow],0];
        mCPLabels.FieldByName('LocationID').AsString := '';
        mCPLabels.FieldByName('ProductLine').AsString := DisplayTexts[FilteredRecordIndex[iRow],1];
        mCPLabels.FieldByName('Vendor').AsString := DisplayTexts[FilteredRecordIndex[iRow],2];
        mCPLabels.FieldByName('MaterialType').AsString := DisplayTexts[FilteredRecordIndex[iRow],3];
        mCPLabels.FieldByName('ProductName').AsString := DisplayTexts[FilteredRecordIndex[iRow],5];
        mCPLabels.FieldByName('Color').AsString := DisplayTexts[FilteredRecordIndex[iRow],8];
        mCPLabels.FieldByName('ConstructionType').AsString := DisplayTexts[FilteredRecordIndex[iRow], 4];
        mCPLabels.FieldByName('RoomName').AsString := '';
        mCPLabels.FieldByName('WallName').AsString := '';
        mCPLabels.FieldByName('WallDirection').AsString := '';
        mCPLabels.FieldByName('Section').AsString := '';
        mCPLabels.FieldByName('Slot').AsString := '';

        mCPLabels.FieldByName('Location').AsString := '';
        mCPLabels.Post;
      end;
    end;
    if frxCPLocationLabels.PrepareReport then frxCPLocationLabels.ShowPreparedReport;
  end;
end;

procedure TfrmAssignSKUtoLocation.SaveSKULocations;
var
  iSKUID, iLocationID, iProductLineID: integer;
begin
  datLocations.DisableControls;
  datSKULocations.Open();
  datLocations.First;

  while not datLocations.eof do
  begin
    iSKUID := datLocations.FieldByName('SKUID').AsInteger;
    iLocationID := datLocations.FieldByName('ID').AsInteger;
    iProductLineID := datLocations.FieldByName('ProductLineID').AsInteger;
//    if datSKULocations.Locate('LocationID;ProductLineID',VarArrayOf([iLocationID,iProductLineID]),[]) then
    if datSKULocations.Locate('LocationID',iLocationID,[]) then
    begin
      if iSKUID = 0 then datSKULocations.Delete
      else
      begin
        datSKULocations.Edit;
        datSKULocations.FieldByName('SKUID').AsInteger := iSKUID;
        datSKULocations.Post;
      end;
    end
    else
    begin
      if iSKUID > 0 then
      begin
        datSKULocations.Insert;
        datSKULocations.FieldByName('SKUID').AsInteger := iSKUID;
        datSKULocations.FieldByName('LocationID').AsInteger := iLocationID;
        datSKULocations.FieldByName('ProductLineID').AsInteger := iProductLineID;
        datSKULocations.Post;
      end;
    end;
    datLocations.Next;
  end;

  datLocations.First;
  datLocations.EnableControls;
end;

procedure TfrmAssignSKUtoLocation.tvLocationsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmAssignSKUtoLocation.tvLocationsDragDrop(Sender, Source: TObject;
  X, Y: Integer);
var
  SourceView : TcxCustomGridView;
  iLocationID, iSKUID, iProductLineID, aRecIndex: integer;
  AHitTest: TcxCustomGridHitTest;
begin
  iLocationID := 0;
  iProductLineID := 0;
  ClickPoint := Point(X, Y);
  AHitTest := (Sender as TcxGridSite).GridView.ViewInfo.GetHitTest(ClickPoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    aRecIndex := tcxGridRecordCellHitTest(AHitTest).GridRecord.RecordIndex;
    iLocationID := tvLocations.DataController.GetValue(aRecIndex, tvLocationsID.Index);
  end;

  with Source as TcxDragCellControlObject do
  begin
    // Obtaining the source Grid View
    SourceView := (Control as TcxGridSite).GridView;
    // Obtaining the source cell value
    // (Sender as TcxTextEdit).Text := SourceView.DataController.DisplayTexts[DragRecord, DragItem];
    iSKUID := StrToIntDef(VarToStr(SourceView.DataController.DisplayTexts[DragRecord, DragItem]),0);
    if SourceView.Name = 'tvSSSKUs' then iProductLineID := 3
    else
    if SourceView.Name = 'tvTLSKUs' then iProductLineID := 5
    else
    if SourceView.Name = 'tvWDSKUs' then iProductLineID := 6
    else
    if SourceView.Name = 'tvCPSKUs' then iProductLineID := 7;

    if datLocations.Locate('ID',iLocationID,[]) then
    begin
      datLocations.Edit;
      datLocations.FieldByName('SKUID').AsInteger := iSKUID;
      datLocations.FieldByName('ProductLineID').AsInteger := iProductLineID;
      datLocations.Post;
      btnSave.Click;
    end;
    if datSSSKUs.Locate('ID',iSKUID,[]) then
    begin
      datSSSKUs.Edit;
      datSSSKUs.FieldByName('LocationID').AsInteger := iLocationID;
      datSSSKUs.Post;
    end;
  end;
end;

procedure TfrmAssignSKUtoLocation.tvLocationsDragOver(Sender, Source: TObject;
  X, Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept := (Source is TcxDragCellControlObject);
end;

procedure TfrmAssignSKUtoLocation.tvLocationsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmAssignSKUtoLocation.tvLocationsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  SKUColumn: TcxCustomGridTableItem;
begin
  SKUColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('SKUID');
  if (SKUColumn <> nil) and
     (Length(VarToStr(ARecord.Values[SKUColumn.Index])) > 0) then
    aStyle := dmShowroomLocations.styHasSKU;
end;

procedure TfrmAssignSKUtoLocation.tvSSSKUsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ClickPoint := Point(X, Y);
end;

procedure TfrmAssignSKUtoLocation.tvSSSKUsProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmAssignSKUtoLocation.tvSSSKUsStartDrag(Sender: TObject;
  var DragObject: TDragObject);
var
  AHitTest: TcxCustomGridHitTest;
  View: TcxGridDBTableView;
  AnotherColumn: TcxGridColumn;
begin
  // To determine over which area the cursor is positioned when drag-and-drop is started
  AHitTest := (Sender as TcxGridSite).GridView.ViewInfo.GetHitTest(ClickPoint);

  if AHitTest.HitTestCode = htCell then // Record is being dragged
  begin
    // Creating a custom Drag Object
    DragObject := TcxDragCellControlObject.Create(Sender as TControl);
    with (DragObject as TcxDragCellControlObject) do
    begin
      View := grdSKUs.FocusedView as TcxGridDBTableView;
      AnotherColumn := View.GetColumnByFieldName('ID');
      DragRecord := TcxGridRecordCellHitTest(AHitTest).GridRecord.RecordIndex;  // Drag record index
//      DragItem := TcxGridRecordCellHitTest(AHitTest).Item.Index;  // Drag item index
      DragItem := AnotherColumn.Index;
    end;
  end;
end;

procedure TfrmAssignSKUtoLocation.tvSSSKUsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  LocationIDColumn: TcxCustomGridTableItem;
  ProductLineIDColumn: TcxCustomGridTableItem;
begin
  LocationIDColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('LocationID');
  ProductLineIDColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('ProductLineID');

  if ((LocationIDColumn <> nil) and
     (Length(VarToStr(ARecord.Values[LocationIDColumn.Index])) > 0)) and
      ((ProductLineIDColumn <> nil) and
       (StrToIntDef(VarToStr(ARecord.Values[ProductLineIDColumn.Index]),0) = 3)) then

    aStyle := dmShowroomLocations.styHasSKU;
end;

procedure TfrmAssignSKUtoLocation.tvTLSKUsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  LocationIDColumn: TcxCustomGridTableItem;
  ProductLineIDColumn: TcxCustomGridTableItem;
begin
  LocationIDColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('LocationID');
  ProductLineIDColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('ProductLineID');

  if ((LocationIDColumn <> nil) and
     (Length(VarToStr(ARecord.Values[LocationIDColumn.Index])) > 0)) and
      ((ProductLineIDColumn <> nil) and
       (StrToIntDef(VarToStr(ARecord.Values[ProductLineIDColumn.Index]),0) = 5)) then

    aStyle := dmShowroomLocations.styHasSKU;

end;

end.
