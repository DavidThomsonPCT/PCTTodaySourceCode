unit ufrmWoodDoorStylesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxLabel, Vcl.Grids, Vcl.DBGrids, cxCurrencyEdit,
  System.UITypes, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.StdCtrls;

type
  TfrmWoodDoorStylesDEF = class(TForm)
    alDB: TActionList;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    pnlTop: TPanel;
    tbPCT: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    datChoiceWoodFinish: TFDQuery;
    qryWoodTypes: TFDQuery;
    qryDoorStyles: TFDQuery;
    dsChoiceWoodFinish: TDataSource;
    dsWoodTypes: TDataSource;
    dsDoorStyles: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    Panel1: TPanel;
    grdFinish: TcxGrid;
    tvFinish: TcxGridDBTableView;
    tvFinishWoodTypeID: TcxGridDBColumn;
    tvFinishDoorStyleID: TcxGridDBColumn;
    lvFinish: TcxGridLevel;
    btnAdd: TButton;
    Panel2: TPanel;
    cxLabel1: TcxLabel;
    cbWoodType: TcxLookupComboBox;
    qryAlreadyExists: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChoiceWoodFinishNewRecord(DataSet: TDataSet);
    procedure cbWoodTypePropertiesChange(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure datChoiceWoodFinishBeforePost(DataSet: TDataSet);
  private
    FWoodTypeID: integer;
    { Private declarations }
    procedure SaveWoodDoorStyles;
    function AlreadyExists(const aWoodTypeID, aFinishID: integer): Boolean;
  public
    { Public declarations }
    property WoodTypeID: integer read FWoodTypeID write FWoodTypeID;
  end;

var
  frmWoodDoorStylesDEF: TfrmWoodDoorStylesDEF;

implementation

{$R *.dfm}

uses udmOptionChoices;

procedure TfrmWoodDoorStylesDEF.acCancelExecute(Sender: TObject);
begin
  datChoiceWoodFinish.Cancel;
  datChoiceWoodFinish.CancelUpdates;
end;

procedure TfrmWoodDoorStylesDEF.acSaveExecute(Sender: TObject);
begin
  SaveWoodDoorStyles;
end;

procedure TfrmWoodDoorStylesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datChoiceWoodFinish.Active and ((datChoiceWoodFinish.State in [dsEdit, dsinsert]) or (datChoiceWoodFinish.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmWoodDoorStylesDEF.AlreadyExists(const aWoodTypeID,
  aFinishID: integer): Boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('WoodTYpeID').AsInteger := aWoodTypeID;
  qryAlreadyExists.ParamByName('DoorStyleID').AsInteger := aFinishID;
  qryAlreadyExists.Open();
  Result := (qryAlreadyExists.RecordCount = 1) and (qryAlreadyExists.FieldByName('Found').AsInteger > 0);
  qryAlreadyExists.Close;
end;

procedure TfrmWoodDoorStylesDEF.btnAddClick(Sender: TObject);
begin
  if datChoiceWoodFinish.State in [dsEdit, dsinsert] then datChoiceWoodFinish.Post;
end;

procedure TfrmWoodDoorStylesDEF.cbWoodTypePropertiesChange(Sender: TObject);
begin
  if ((datChoiceWoodFinish.State in [dsEdit, dsinsert]) or (datChoiceWoodFinish.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveWoodDoorStyles;
    end
    else
    begin
      if datChoiceWoodFinish.State in [dsEdit, dsinsert] then datChoiceWoodFinish.Post;
      datChoiceWoodFinish.CancelUpdates;
    end;
  end
  else
  begin
    datChoiceWoodFinish.Close;
    datChoiceWoodFinish.Open();
  end;
end;

procedure TfrmWoodDoorStylesDEF.datChoiceWoodFinishBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('WoodTypeID').AsInteger, DataSet.FieldByName('DoorStyleID').AsInteger) then
  begin
    MessageDlg('Wood Type and Door Style already exists.', mtWarning, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmWoodDoorStylesDEF.datChoiceWoodFinishNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WoodTypeID').AsInteger := qryWoodTypes.FieldByName('ID').AsInteger;
end;

procedure TfrmWoodDoorStylesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if ((datChoiceWoodFinish.State in [dsEdit, dsinsert]) or (datChoiceWoodFinish.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveWoodDoorStyles;
    end
    else
    begin
      datChoiceWoodFinish.Cancel;
      datChoiceWoodFinish.CancelUpdates;
    end;
  end;
end;

procedure TfrmWoodDoorStylesDEF.FormShow(Sender: TObject);
begin
  qryWoodTypes.Close;
  qryWoodTypes.Open();

  qryDoorStyles.Close;
  qryDoorStyles.Open();

  if FWoodTypeID <> 0 then
  begin
    if qryWoodTypes.Locate('ID',FWoodTypeID,[]) then
    begin
      cbWoodType.Text := qryWoodTypes.FieldByName('Description').AsString;
      datChoiceWoodFinish.Close;
      datChoiceWoodFinish.Open();
    end;
  end;
end;

procedure TfrmWoodDoorStylesDEF.SaveWoodDoorStyles;
var
  iErrors: integer;
begin
  if datChoiceWoodFinish.State in [dsEdit, dsInsert] then datChoiceWoodFinish.Post;
  if datChoiceWoodFinish.ChangeCount > 0 then
  begin
    dmOptionChoices.conMPCS.StartTransaction;
    iErrors := datChoiceWoodFinish.ApplyUpdates;
    if iErrors = 0 then
    begin
      datChoiceWoodFinish.CommitUpdates;
      dmOptionChoices.conMPCS.Commit;
    end
    else
    dmOptionChoices.conMPCS.Rollback;
  end;
end;

end.
