unit ufrmHardwareStyles;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, ADODB, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxDBLookupComboBox, cxDropDownEdit, dxBarBuiltInMenu, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxImage;

type
  TfrmHardwareStyles = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    pnlMain: TPanel;
    tvHardwareStyles: TcxGridDBTableView;
    lvHardwareStyles: TcxGridLevel;
    grdHardwareStyles: TcxGrid;
    dsHardwareStyles: TDataSource;
    tvHardwareStylesID: TcxGridDBColumn;
    tvHardwareStylesDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datHardwareStyles: TFDQuery;
    tvHardwareStylesHardwareApplicationID: TcxGridDBColumn;
    qryApplications: TFDQuery;
    dsApplications: TDataSource;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvHardwareStylesCatalogImage: TcxGridDBColumn;
    pmImage: TPopupMenu;
    ViewImage1: TMenuItem;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvHardwareStylesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datHardwareStylesBeforePost(DataSet: TDataSet);
    procedure ViewImage1Click(Sender: TObject);
  private
    function AlreadyExists(const aDescription: String; const aHardwareApplicationID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHardwareStyles: TfrmHardwareStyles;

implementation

uses udmOptionChoices, ufrmKnobsImage;

{$R *.dfm}

procedure TfrmHardwareStyles.acCancelExecute(Sender: TObject);
begin
  datHardwareStyles.Cancel;
end;

procedure TfrmHardwareStyles.acNewExecute(Sender: TObject);
begin
  if datHardwareStyles.State in [dsEdit, dsInsert] then datHardwareStyles.Post;
  datHardwareStyles.Append;
end;

procedure TfrmHardwareStyles.acPostExecute(Sender: TObject);
begin
  if datHardwareStyles.State in [dsEdit, dsInsert] then datHardwareStyles.Post;
  datHardwareStyles.Close;
  datHardwareStyles.Open;
end;

procedure TfrmHardwareStyles.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datHardwareStyles.Active and (datHardwareStyles.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmHardwareStyles.AlreadyExists(const aDescription: String; const aHardwareApplicationID: integer): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.ParamByName('HardwareApplicationID').AsInteger := aHardwareApplicationID;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmHardwareStyles.datHardwareStylesBeforePost(DataSet: TDataSet);
begin
  if DataSet.State in [dsInsert] then
  begin
    if AlreadyExists(DataSet.FieldByName('Description').AsString,
        DataSet.FieldByName('HardwareApplicationID').AsInteger) then
    begin
      MessageDlg('This Hardware Style already exists.', mtError, [mbOK], 0);
      Abort;
    end;
  end;
end;

procedure TfrmHardwareStyles.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datHardwareStyles.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datHardwareStyles.Post
    else
      datHardwareStyles.Cancel;
  end;
end;

procedure TfrmHardwareStyles.FormShow(Sender: TObject);
begin
  qryApplications.Close;
  qryApplications.Open();

  datHardwareStyles.Close;
  datHardwareStyles.Open;
end;

procedure TfrmHardwareStyles.tvHardwareStylesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmHardwareStyles.ViewImage1Click(Sender: TObject);
var
  frmKnobsImage: TfrmKnobsImage;
  iRecordID: integer;
  sID: String;
begin
  inherited;
  if tvHardwareStyles.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvHardwareStyles.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvHardwareStyles.DataController.GetValue(iRecordID, tvHardwareStylesID.Index));
  frmKnobsImage := TfrmKnobsImage.Create(self);
  try
    frmKnobsImage.ID := StrToIntDef(sID,0);
    frmKnobsImage.ShowModal;
  finally
    frmKnobsImage.Release;
  end;
end;

end.
