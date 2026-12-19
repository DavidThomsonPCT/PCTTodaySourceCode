unit ufrmAssignOptiontoRooms;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxLabel, cxTextEdit, cxDBEdit, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxCurrencyEdit, cxImage, cxMemo, Vcl.StdCtrls, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, System.Types, PCTExpandAll,
  PCTCollapseAll, PCTResetGrid, PCTRefreshButton, System.UITypes;

type
  TfrmAssignOptiontoRooms = class(TForm)
    qryPlanInfo: TFDQuery;
    dsPlanInfo: TDataSource;
    qryRoomInfo: TFDQuery;
    dsRoomInfo: TDataSource;
    JvCaptionPanel2: TJvCaptionPanel;
    edtPlan: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtPlanName: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtAddendum: TcxDBTextEdit;
    JvCaptionPanel3: TJvCaptionPanel;
    Label1: TLabel;
    edtRoomNumber: TcxDBTextEdit;
    Label2: TLabel;
    edtRoomType: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtBase: TcxDBCurrencyEdit;
    cxLabel5: TcxLabel;
    edtLocation: TcxDBTextEdit;
    Label3: TLabel;
    edtRoomName: TcxDBTextEdit;
    Label4: TLabel;
    Label5: TLabel;
    mNotes: TcxDBMemo;
    edtFullHeight: TcxDBCurrencyEdit;
    cxLabel6: TcxLabel;
    edtIsland: TcxDBCurrencyEdit;
    cxLabel7: TcxLabel;
    edtUpper: TcxDBCurrencyEdit;
    edtPeninsula: TcxDBCurrencyEdit;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    edtMisc: TcxDBCurrencyEdit;
    Bevel1: TBevel;
    iImage: TcxDBImage;
    JvCaptionPanel1: TJvCaptionPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datAssigned: TFDQuery;
    dsAssigned: TDataSource;
    qryGeneralOptions: TFDQuery;
    qryMainCategories: TFDQuery;
    qrySubCategories: TFDQuery;
    qryProjectOptions: TFDQuery;
    dsGeneralOptions: TDataSource;
    dsMainCategories: TDataSource;
    dsSubCategories: TDataSource;
    dsProjectOptions: TDataSource;
    tvAssigned: TcxGridDBTableView;
    lvAssigned: TcxGridLevel;
    grdAssigned: TcxGrid;
    datAssignedProjectOptionID: TIntegerField;
    datAssignedPlanRoomID: TIntegerField;
    datAssignedOptionCode: TStringField;
    datAssignedMainCategory: TStringField;
    tvAssignedProjectOptionID: TcxGridDBColumn;
    tvAssignedPlanRoomID: TcxGridDBColumn;
    tvAssignedOptionCode: TcxGridDBColumn;
    tvAssignedMainCategory: TcxGridDBColumn;
    tvAssignedColumn1: TcxGridDBColumn;
    datAssignedOptionDescription: TStringField;
    qryAvailable: TFDQuery;
    dsAvailable: TDataSource;
    tvAvailable: TcxGridDBTableView;
    lvAvailable: TcxGridLevel;
    grdAvailable: TcxGrid;
    tvAvailableID: TcxGridDBColumn;
    tvAvailableOptionCode: TcxGridDBColumn;
    tvAvailableProjectOptionDescription: TcxGridDBColumn;
    tvAvailableGeneralCategoryID: TcxGridDBColumn;
    tvAvailableGeneralCategory: TcxGridDBColumn;
    tvAvailableMainCategoryID: TcxGridDBColumn;
    tvAvailableMainCategory: TcxGridDBColumn;
    tvAvailableMainCategorySort: TcxGridDBColumn;
    tvAvailableOptionsSubCategoryID: TcxGridDBColumn;
    tvAvailableSubCategory: TcxGridDBColumn;
    Panel1: TPanel;
    ToolBar2: TToolBar;
    ToolButton2: TToolButton;
    ToolButton5: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    Panel2: TPanel;
    ToolBar3: TToolBar;
    ToolButton3: TToolButton;
    PCTRefreshButton2: TPCTRefreshButton;
    PCTResetGrid2: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTCollapseAll2: TPCTCollapseAll;
    PCTExpandAll2: TPCTExpandAll;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure tvAssignedEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvAssignedDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure tvAssignedDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure tvAvailableMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvAvailableStartDrag(Sender: TObject;
      var DragObject: TDragObject);
    procedure datAssignedNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FContractAddendumID: integer;
    FRoomID: integer;
    FProjectID: integer;
    FPlanID: integer;
    ClickPoint: TPoint;
    procedure SaveAssigned;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property PlanID: integer read FPlanID write FPlanID;
    property ContractAddendumID: integer read FContractAddendumID write FContractAddendumID;
    property RoomID: integer read FRoomID write FRoomID;
  end;

type
  TcxDragCellControlObject = class(TcxDragControlObject)
  public
    DragRecord: Integer;
    DragItem: Integer;
  end;

var
  frmAssignOptiontoRooms: TfrmAssignOptiontoRooms;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, uGridOperations;

procedure TfrmAssignOptiontoRooms.acCancelExecute(Sender: TObject);
begin
  if datAssigned.State in [dsEdit, dsinsert] then datAssigned.Post;
  datAssigned.CancelUpdates;
end;

procedure TfrmAssignOptiontoRooms.acSaveExecute(Sender: TObject);
begin
  SaveAssigned;
end;

procedure TfrmAssignOptiontoRooms.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datAssigned.Active and ((datAssigned.State in [dsEdit, dsinsert]) or (datAssigned.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAssignOptiontoRooms.datAssignedNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PlanRoomID').AsInteger := FRoomID;
end;

procedure TfrmAssignOptiontoRooms.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if ((datAssigned.State in [dsEdit, dsinsert]) or (datAssigned.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveAssigned
    else
      begin
        datAssigned.Cancel;
        datAssigned.CancelUpdates;
      end;
  end;
end;

procedure TfrmAssignOptiontoRooms.FormShow(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
  SaveGridtoRegistry(tvAssigned);
  SaveGridToRegistry(tvAvailable);

  qryPlanInfo.Close;
  qryPlanInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPlanInfo.ParamByName('PlanID').AsInteger := FPlanID;
  qryPlanInfo.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  qryPlanInfo.Open();

  qryRoomInfo.Close;
  qryRoomInfo.ParamByName('RoomID').AsInteger := FRoomID;
  qryRoomInfo.Open();

  qryProjectOptions.Close;
  qryProjectOptions.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectOptions.Open();

  qryAvailable.Close;
  qryAvailable.ParamByName('ProjectID').AsInteger := FProjectID;
  qryAvailable.Open();

  datAssigned.Close;
  datAssigned.ParamByName('PlanRoomID').AsInteger := FRoomID;
  datAssigned.Open();
end;

procedure TfrmAssignOptiontoRooms.SaveAssigned;
var
  iErrors: integer;
begin
  if datAssigned.State in [dsEdit, dsInsert] then datAssigned.Post;
  if datAssigned.ChangeCount > 0 then
  begin
    dmProjectPlansAmendments.conMPCS.StartTransaction;
    iErrors := datAssigned.ApplyUpdates;
    if iErrors = 0 then
    begin
      datAssigned.CommitUpdates;
      dmProjectPlansAmendments.conMPCS.Commit;
    end
    else
    dmProjectPlansAmendments.conMPCS.Rollback;
  end;
end;

procedure TfrmAssignOptiontoRooms.tvAssignedDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var
  SourceView : TcxCustomGridView;
  iOptionID: integer;
begin
  ClickPoint := Point(X, Y);

  with Source as TcxDragCellControlObject do
  begin
    // Obtaining the source Grid View
    SourceView := (Control as TcxGridSite).GridView;
    // Obtaining the source cell value
    // (Sender as TcxTextEdit).Text := SourceView.DataController.DisplayTexts[DragRecord, DragItem];
    iOptionID := StrToIntDef(VarToStr(SourceView.DataController.DisplayTexts[DragRecord, DragItem]),0);
    begin
      datAssigned.Append;
      datAssigned.FieldByName('ProjectOptionID').AsInteger := iOptionID;
      datAssigned.Post;
    end;
  end;
end;

procedure TfrmAssignOptiontoRooms.tvAssignedDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept := (Source is TcxDragCellControlObject);
end;

procedure TfrmAssignOptiontoRooms.tvAssignedEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmAssignOptiontoRooms.tvAvailableMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ClickPoint := Point(X, Y);
end;

procedure TfrmAssignOptiontoRooms.tvAvailableStartDrag(Sender: TObject;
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
      View := grdAvailable.FocusedView as TcxGridDBTableView;
      AnotherColumn := View.GetColumnByFieldName('ID');
      DragRecord := TcxGridRecordCellHitTest(AHitTest).GridRecord.RecordIndex;  // Drag record index
//      DragItem := TcxGridRecordCellHitTest(AHitTest).Item.Index;  // Drag item index
      DragItem := AnotherColumn.Index;
    end;
  end;
end;

end.
