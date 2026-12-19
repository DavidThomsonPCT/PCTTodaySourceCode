unit ufrmJobComplete;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxTextEdit, cxDBEdit, cxControls, cxContainer, cxEdit, cxLabel, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxGraphics, StdCtrls, cxMemo, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, DB, cxDBData, cxDBLookupComboBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters;

type
  TfrmJobComplete = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    JvCaptionPanel1: TJvCaptionPanel;
    edClosedByMfg: TcxDBDateEdit;
    cxLabel2: TcxLabel;
    cxLabel1: TcxLabel;
    edCommitted: TcxDBDateEdit;
    cxLabel3: TcxLabel;
    edComplete: TcxDBComboBox;
    cxLabel4: TcxLabel;
    edMissingItems: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    memIncomplete: TcxDBMemo;
    Label25: TLabel;
    edLoggedInBy: TcxDBTextEdit;
    Label27: TLabel;
    edLoggedInDate: TcxDBDateEdit;
    cxLabel6: TcxLabel;
    memComments: TcxDBMemo;
    Label5: TLabel;
    edCommittedInstall: TcxDBDateEdit;
    edMfgCommit: TcxDBDateEdit;
    lblCommittedMfg: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edClosedByMfgPropertiesEditValueChanged(Sender: TObject);
    procedure edCompletePropertiesCloseUp(Sender: TObject);
    procedure memCommentsPropertiesEditValueChanged(Sender: TObject);
    procedure gvPartsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvPartsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvPartsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvPartsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvPartsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sFormName : String;
  end;

var
  frmJobComplete: TfrmJobComplete;

implementation
uses udmMfgQuantities, ufrmMfgQuantities, uGasBinder;

{$R *.dfm}

procedure TfrmJobComplete.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmMfgQuantities.qryJobComplete.Cancel;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmJobComplete.btnPostClick(Sender: TObject);
var sComplete, sSql1 : String;
begin
  inherited;
  Toolbar1.SetFocus;

//  //check required fields
//  with dmMfgQuantities.qryPartsEdit do begin
//    //check for required fields
//    if (State = dsInsert) or (State = dsEdit) then begin
//    with gvParts.DataController do begin
//      if VarToStr(GetValue(-1, gvPartsCategory.Index)) = '' then begin
//        MessageDlg('Please fill in the ''Category'' field for the Part Information.', mtError, [mbOK],0);
//        exit;
//      end else if VarToStr(GetValue(-1, gvPartsFinish_Type.Index)) = '' then begin
//        MessageDlg('Please fill in the ''Finish Type'' field for the Part Information.', mtError, [mbOK],0);
//        exit;
//      end;
//    end;
//   end;
//  end;


  if ((edClosedByMfg.Text <> '') AND (edComplete.Text = '')) then begin
    MessageDlg('Please fill in the Shipped 100% Complete field.', mtWarning, [mbOK], 0);
    edComplete.SetFocus;
    exit;
  end;

  if ((edComplete.Text = 'No') AND (edMissingItems.Text = '')) then begin
    MessageDlg('Please enter the # of Missing Items and Comments.', mtWarning, [mbOK], 0);
    edMissingItems.SetFocus;
    exit;
  end;

  with dmMfgQuantities.qryJobComplete do begin
    Edit;
    Post;
  end;

  //UPDATE PERCENT FIELD IF YES/NO
  sComplete := edComplete.Text;
  if sComplete = 'Yes' then begin
    sSql1 := 'UPDATE PCJobData SET Percent_Complete_Of_Job = 1 WHERE ID = '''+sJobID+''' ';
    end else begin
    sSql1 := 'UPDATE PCJobData SET Percent_Complete_Of_Job = 0 WHERE ID = '''+sJobID+''' ';
    end;
    with dmMfgQuantities.ADOCommand1 do begin
      CommandText := sSql1;
      Execute;
    end;

  if sComplete = 'No' then
      with dmMfgQuantities.ADOCommand1 do begin
      CommandText := 'UPDATE PCJobData SET Percent_Complete_Delivery = 0, Delivery_Complete = ''No'' WHERE ID = '''+sJobID+''' ';
      Execute;
    end;
//
//    //post Parts information
//    with dmMfgQuantities.qryPartsEdit do begin
//      if (State = dsInsert) then begin
//        dmMfgQuantities.qryPartsEdit.Edit;
//        dmMfgQuantities.qryPartsEdit.FieldValues['JobID'] := sJobID;
//        dmMfgQuantities.qryPartsEdit.FieldValues['JobNum'] := edJobNum.Text;
//        dmMfgQuantities.qryPartsEdit.FieldValues['Part'] := edPart.Text;
//        dmMfgQuantities.qryPartsEdit.FieldValues['mfg_commitdate'] := edMfgCommit.Text;
//        dmMfgQuantities.qryPartsEdit.FieldValues['LoggedInDate'] := DateToStr(Now);
//        dmMfgQuantities.qryPartsEdit.FieldValues['LoggedInBy'] := gasBinder.UserID;
//        Post;
//      end;
//    end;
//
//    //post Parts information
//    with dmMfgQuantities.qryPartsEdit do begin
//      if (State = dsEdit) then begin
//        dmMfgQuantities.qryPartsEdit.Edit;
//        dmMfgQuantities.qryPartsEdit.FieldValues['JobID'] := sJobID;
//        dmMfgQuantities.qryPartsEdit.FieldValues['JobNum'] := edJobNum.Text;
//        dmMfgQuantities.qryPartsEdit.FieldValues['Part'] := edPart.Text;
//        Post;
//      end;
//    end;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmJobComplete.edClosedByMfgPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmJobComplete.edCompletePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if edComplete.Text = 'No' then begin
    edMissingItems.Enabled  := True;
    memIncomplete.Enabled   := True;
    edMissingItems.SetFocus;
  end;
  if edComplete.Text = 'Yes' then begin
    edMissingItems.Enabled  := False;
    memIncomplete.Enabled   := False;
    Toolbar1.SetFocus;
  end;
  if edLoggedInDate.Text = '' then edLoggedInDate.Text  := DateToStr(Now);
  if edLoggedInBy.Text = '' then edLoggedInBy.Text    := gasBinder.UserID;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmJobComplete.FormCreate(Sender: TObject);
begin
  FormRev := '1.0g';
  inherited;

end;

procedure TfrmJobComplete.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmMfgQuantities.qryJobComplete do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM PCJobData WHERE ID = '''+sJobID+''' ');
    Open;
  end;

  //disable if complete
  if edClosedByMfg.Text <> '' then begin
  edClosedByMfg.Enabled := False;
  edMissingItems.Enabled := False;
  memIncomplete.Enabled := False;
  edComplete.Enabled := False;
  end;
end;

procedure TfrmJobComplete.gvPartsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
//  inherited;
//  if (TcxGridDBTableView(sender).DataController.DataSet.State = dsInsert) and
//     (ARecord.RecordIndex <> -1) then
//    AAllow := False;
end;

procedure TfrmJobComplete.gvPartsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
//  if TcxGridDBTableView(sender).DataController.DataSet.State = dsInsert then
//    Abort;
end;

procedure TfrmJobComplete.gvPartsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;

//  AAllow := True;
//  if ((AItem =  gvPartsMfgNotes) OR (AItem = gvPartsFinishNotes)) then AAllow := True;
//  if ((AItem =  gvPartsMfgDate) OR (AItem = gvPartsFinishDate)  OR (AItem = gvPartsQADate)) then AAllow := False;
//  if ((AItem =  gvPartsLoggedInBy) OR (AItem = gvPartsLoggedInDate)) then AAllow := False;

end;

procedure TfrmJobComplete.gvPartsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmJobComplete.gvPartsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmJobComplete.memCommentsPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

end.
