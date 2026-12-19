unit ufrmEditTaskQty;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ToolWin, ComCtrls, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxStyles, dxSkinsCore, 
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxContainer, cxLabel, cxTextEdit, cxCurrencyEdit, PCTRefreshButton, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmEditTaskQty = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    pnltask: TJvCaptionPanel;
    gvTaskQty: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxLabel1: TcxLabel;
    lblJobNum: TcxLabel;
    gvTaskQtyJobID: TcxGridDBColumn;
    gvTaskQtyManuf_Finish_ID: TcxGridDBColumn;
    gvTaskQtyManufID: TcxGridDBColumn;
    gvTaskQtyDepartment: TcxGridDBColumn;
    gvTaskQtyTask_Group: TcxGridDBColumn;
    gvTaskQtyTask_Type: TcxGridDBColumn;
    gvTaskQtyTotalQty: TcxGridDBColumn;
    gvTaskQtyCompletedQty: TcxGridDBColumn;
    gvTaskQtyPercentComplete: TcxGridDBColumn;
    gvTaskQtyTotalBaselineHours: TcxGridDBColumn;
    gvTaskQtyBaseline_UnitsPerHour: TcxGridDBColumn;
    cxLabel2: TcxLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxLabel3: TcxLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    btnPost: TToolButton;
    ToolButton4: TToolButton;
    btnCancel: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvTaskQtyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvGroupQtyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvTaskQtyTotalBaselineHoursGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnCancelClick(Sender: TObject);
    procedure cxDBDateEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sJobNumFull : String;
  end;

var
  frmEditTaskQty: TfrmEditTaskQty;

implementation
uses udmManufQuantities, ufrmMfgQuantities;

{$R *.dfm}

procedure TfrmEditTaskQty.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmManufQuantities.qryJobInfo.Cancel;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmEditTaskQty.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmManufQuantities.qryJobInfo do begin
    Edit;
    Post;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmEditTaskQty.cxDBDateEdit1PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmEditTaskQty.FormCreate(Sender: TObject);
begin
  FormRev := '1.1c';
  inherited;

end;

procedure TfrmEditTaskQty.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  lblJobNum.Caption := sJobNumFull;

  with dmManufQuantities.qryTaskQty do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Manuf_Task_Quantities_View WHERE JobID = '''+sJobID+''' ');
    Open;
  end;

//  with dmManufQuantities.qryGroupQty do begin
//    Close;
//    sql.Clear;
//    sql.Add('SELECT * FROM Manuf_Group_Quantities_View WHERE JobID = '''+sJobID+''' ');
//    Open;
//  end;

  with dmManufQuantities.qryJobInfo do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM PCJobData WHERE ID = '''+sJobID+''' ');
    Open;
  end;

end;

procedure TfrmEditTaskQty.gvTaskQtyEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if ((AItem = gvTaskQtyTotalQty) OR (AItem = gvTaskQtyCompletedQty) OR (AItem = gvTaskQtyPercentComplete)) then AAllow := True else AAllow := False;
end;

procedure TfrmEditTaskQty.gvTaskQtyTotalBaselineHoursGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
   if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmEditTaskQty.gvGroupQtyEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
//  if ((AItem = gvGroupQtyTotalQty) OR (AItem = gvGroupQtyCompletedQty) OR (AItem = gvGroupQtyPercentComplete)) then AAllow := True else AAllow := False;
end;

end.
