unit ufrmITCheckList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.StdCtrls, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxHyperLinkEdit, cxButtonEdit, cxCurrencyEdit, System.ImageList,
  Vcl.ImgList, cxImageList, Vcl.Menus, frxClass, frxDBSet, frxExportBaseDialog,
  frxExportPDF, cxImageComboBox, System.UITypes, System.Actions, Vcl.ActnList,
  PCTPrint, Vcl.ComCtrls, Vcl.ToolWin, dxUIAClasses, frCoreClasses;

type
  TfrmITCheckList = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    datChecklist: TFDQuery;
    dsChecklist: TDataSource;
    datChecklistItems: TFDQuery;
    dsChecklistItems: TDataSource;
    tvChecklist: TcxGridDBTableView;
    lvChecklist: TcxGridLevel;
    grdChecklist: TcxGrid;
    tvItems: TcxGridDBTableView;
    lvItems: TcxGridLevel;
    grdItems: TcxGrid;
    tvItemsID: TcxGridDBColumn;
    tvItemsChecklistID: TcxGridDBColumn;
    tvItemsItemDescription: TcxGridDBColumn;
    tvItemsInstructions: TcxGridDBColumn;
    tvChecklistID: TcxGridDBColumn;
    tvChecklistChecklistDescription: TcxGridDBColumn;
    tvItemsSortOrder: TcxGridDBColumn;
    tvItemsGetDocs: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styHeader: TcxStyle;
    styOdd: TcxStyle;
    OpenDialog1: TOpenDialog;
    imageList32: TcxImageList;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Print1: TMenuItem;
    N1: TMenuItem;
    Exit1: TMenuItem;
    qryChecklistPrint: TFDQuery;
    frxCheckList: TfrxReport;
    frxDBCheckListPrint: TfrxDBDataset;
    tvChecklistPrint: TcxGridDBColumn;
    Splitter1: TSplitter;
    frxPDFExport1: TfrxPDFExport;
    PopupMenu1: TPopupMenu;
    ClearInstructions1: TMenuItem;
    ReSequenceSort1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    ResequenceSort2: TMenuItem;
    cmdReSequenceSort: TFDCommand;
    tvItemsRequired: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    btnPrint: TToolButton;
    imageList16: TcxImageList;
    procedure FormShow(Sender: TObject);
    procedure datChecklistAfterScroll(DataSet: TDataSet);
    procedure datChecklistItemsNewRecord(DataSet: TDataSet);
    procedure tvItemsGetDocsPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Print1Click(Sender: TObject);
    procedure tvChecklistColumn1PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure ClearInstructions1Click(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datChecklistBeforeDelete(DataSet: TDataSet);
    procedure tvItemsInstructionsGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure ReSequenceSort1Click(Sender: TObject);
    procedure tvItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    FCheckListID: integer;
    procedure LoadCheckListItems(const aCheckListID: integer);
    procedure PrintCheckList(const aCheckListID: integer);
    procedure ReSequenceSort(const aCheckListID: integer);
    function HasItems(const aChecklistID: integer): boolean;
    procedure DeleteChecklistItems(const aChecklistID: integer);
  public
    { Public declarations }
  end;

var
  frmITCheckList: TfrmITCheckList;

implementation

{$R *.dfm}

uses udmHelpDesk;

procedure TfrmITCheckList.acCancelExecute(Sender: TObject);
begin
  if datChecklist.State in [dsEdit, dsInsert] then datCheckList.Cancel;
  if datChecklistItems.State in [dsEdit, dsInsert] then datChecklistItems.Cancel;
end;

procedure TfrmITCheckList.acSaveExecute(Sender: TObject);
begin
  if datChecklist.State in [dsEdit, dsInsert] then datCheckList.Post;
  if datChecklistItems.State in [dsEdit, dsInsert] then datChecklistItems.Post;
end;

procedure TfrmITCheckList.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datChecklist.Active and (datChecklist.State in [dsEdit, dsInsert])) or
    (datChecklistItems.Active and (datChecklistItems.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmITCheckList.btnPrintClick(Sender: TObject);
begin
  PrintCheckList(
    StrToIntDef(VarToStr(tvChecklist.DataController.GetValue(
      tvChecklist.Controller.SelectedRecords[0].RecordIndex, tvChecklistID.Index)),0));
end;

procedure TfrmITCheckList.ClearInstructions1Click(Sender: TObject);
begin
  if not(datChecklistItems.State in [dsInsert, dsEdit]) then datChecklistItems.Edit;
  datChecklistItems.FieldByName('Instructions').Clear;
  datCheckListItems.Post;
end;

procedure TfrmITCheckList.datChecklistAfterScroll(DataSet: TDataSet);
begin
  FCheckListID := DataSet.FieldByName('ID').AsInteger;
  LoadCheckListItems(FCheckListID);
end;

procedure TfrmITCheckList.datChecklistBeforeDelete(DataSet: TDataSet);
begin
  if HasItems(DataSet.FieldByName('ID').AsInteger) then
  begin
    if (MessageDlg('All Checklist Items will be deleted.'+#13+#10+'Continue?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      DeleteChecklistItems(DataSet.FieldByName('ID').AsInteger);
    end
    else
    begin
      Abort;
    end;
  end;
end;

procedure TfrmITCheckList.datChecklistItemsNewRecord(DataSet: TDataSet);
var
  iRecIdx: integer;
begin
  iRecIdx := tvChecklist.Controller.SelectedRecords[0].RecordIndex;
  DataSet.FieldByName('ChecklistID').AsInteger :=
    StrToIntDef(VarToStr(tvChecklist.DataController.GetValue(iRecIdx, tvChecklistID.Index)),0);
end;

procedure TfrmITCheckList.DeleteChecklistItems(const aChecklistID: integer);
var
  cmd : TFDCommand;
begin
  cmd := TFDCommand.Create(nil);
  cmd.Connection := dmHelpdesk.conITAssets;
  cmd.CommandText.Add
    ('DELETE FROM ChecklistItem WHERE ChecklistID = ' + IntToStr(aChecklistID));
  cmd.Execute();
  cmd.Free;
end;

procedure TfrmITCheckList.Exit1Click(Sender: TObject);
begin
  Close;
end;

procedure TfrmITCheckList.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datChecklistItems.State in [dsinsert, dsEdit]) or (datChecklist.State in [dsinsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datChecklistItems.State in [dsinsert, dsEdit]) then datChecklistItems.Post;
      if (datChecklist.State in [dsinsert, dsEdit]) then datChecklist.Post;
    end
    else
    begin
      datChecklistItems.Cancel;
      datChecklist.Cancel;
    end;
  end;
end;

procedure TfrmITCheckList.FormShow(Sender: TObject);
begin
  datCheckList.Close;
  datCheckList.Open();
end;

function TfrmITCheckList.HasItems(const aChecklistID: integer): boolean;
var
  qry : TFDQuery;
begin
  Result := False;
  qry := TFDQuery.Create(nil);
  qry.Connection := dmHelpdesk.conITAssets;
  qry.SQL.Add
    ('SELECT COUNT(*) AS ItemCount FROM ChecklistItem WHERE ChecklistID = ' + IntToStr(aChecklistID));
  qry.Open();
  if qry.RecordCount = 1 then
  begin
    Result := qry.Fields[0].AsInteger > 0;
  end;
  qry.Close;
  qry.Free;
end;

procedure TfrmITCheckList.LoadCheckListItems(const aCheckListID: integer);
begin
  datChecklistItems.Close;
  datChecklistItems.ParamByName('ChecklistID').AsInteger := aCheckListID;
  datChecklistItems.Open();
end;

procedure TfrmITCheckList.Print1Click(Sender: TObject);
begin
  PrintCheckList(
    StrToIntDef(VarToStr(tvChecklist.DataController.GetValue(
      tvChecklist.Controller.SelectedRecords[0].RecordIndex, tvChecklistID.Index)),0));
end;

procedure TfrmITCheckList.PrintCheckList(const aCheckListID: integer);
begin
  qryChecklistPrint.Close;
  qryChecklistPrint.ParamByName('CheckListID').AsInteger :=aCheckListID;
  qryChecklistPrint.Open;
  if frxCheckList.PrepareReport then frxCheckList.ShowPreparedReport;
  qryChecklistPrint.Close;
end;

procedure TfrmITCheckList.ReSequenceSort(const aCheckListID: integer);
begin
  cmdReSequenceSort.ParamByName('CheckListID').AsInteger := aCheckListID;
  cmdReSequenceSort.Execute();
  LoadCheckListItems(FCheckListID);
end;

procedure TfrmITCheckList.ReSequenceSort1Click(Sender: TObject);
begin
  ReSequenceSort(
    StrToIntDef(VarToStr(tvChecklist.DataController.GetValue(
      tvChecklist.Controller.SelectedRecords[0].RecordIndex, tvChecklistID.Index)),0));
end;

procedure TfrmITCheckList.tvChecklistColumn1PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  PrintCheckList(
    StrToIntDef(VarToStr(tvChecklist.DataController.GetValue(
      tvChecklist.Controller.SelectedRecords[0].RecordIndex, tvChecklistID.Index)),0));
end;

procedure TfrmITCheckList.tvItemsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
//  AAllow := False;
//  if AItem = tvItemsInstructions then AAllow := True;
end;

procedure TfrmITCheckList.tvItemsGetDocsPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  if OpenDialog1.Execute then
  begin
    if not(datChecklistItems.State in [dsInsert, dsEdit]) then datChecklistItems.Edit;
    datChecklistItems.FieldByName('Instructions').AsString := OpenDialog1.FileName;
    datCheckListItems.Post;
  end;
end;

procedure TfrmITCheckList.tvItemsInstructionsGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if AText <> NULL then AText := ExtractFilename(AText);
end;

end.
