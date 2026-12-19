unit ufrmYellowDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.ImageList,
  Vcl.ImgList, dxmdaset, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, cxTextEdit,
  Vcl.StdCtrls, Datasnap.DBClient, Datasnap.Provider, System.UITypes;

type
  TfrmYellowDEF = class(TForm)
    img: TImageList;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsYellow: TDataSource;
    tvYellow: TcxGridDBTableView;
    lvYellow: TcxGridLevel;
    grdYellow: TcxGrid;
    tvYellowRecId: TcxGridDBColumn;
    tvYellowID: TcxGridDBColumn;
    tvYellowDescription: TcxGridDBColumn;
    tvYellowJobID: TcxGridDBColumn;
    tvYellowSquareFootage: TcxGridDBColumn;
    tvYellowSheetCount: TcxGridDBColumn;
    Panel1: TPanel;
    datYellow: TADODataSet;
    dspYellow: TDataSetProvider;
    cdsYellow: TClientDataSet;
    cdsYellowID: TIntegerField;
    cdsYellowDescription: TStringField;
    cdsYellowJobID: TIntegerField;
    cdsYellowSquareFootage: TFloatField;
    cdsYellowSheetCount: TFloatField;
    updYellow: TADOCommand;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure tvYellowEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cdsYellowCalcFields(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FJobID: integer;
    FTotalSquareFootage: real;
    { Private declarations }
    procedure GetData(const aJobID: Integer);
    procedure SaveData;
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property TotalSquareFootage: real read FTotalSquareFootage write FTotalSquareFootage;
  end;

var
  frmYellowDEF: TfrmYellowDEF;

implementation

{$R *.dfm}

uses udmPartsQtyDataEntry;

{ TfrmYellow }

procedure TfrmYellowDEF.acCancelExecute(Sender: TObject);
begin
  cdsYellow.CancelUpdates;
  GetData(FJobID);
end;

procedure TfrmYellowDEF.acSaveExecute(Sender: TObject);
begin
  if cdsYellow.State in [dsInsert,dsEdit] then cdsYellow.Post;
  SaveData;
  GetData(FJobID);
end;

procedure TfrmYellowDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    (cdsYellow.Active) and ((cdsYellow.State in [dsInsert,dsEdit]) or (cdsYellow.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmYellowDEF.cdsYellowCalcFields(DataSet: TDataSet);
begin
  if DataSet.FieldByName('SquareFootage').AsFloat > 0 then
  begin
    DataSet.FieldByName('SheetCount').AsFloat :=
      DataSet.FieldByName('SquareFootage').AsFloat / 32;
  end;
end;

procedure TfrmYellowDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsYellow.State in [dsInsert,dsEdit] then cdsYellow.Post;

  if ((cdsYellow.State in [dsInsert,dsEdit]) or (cdsYellow.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveData
    else
      cdsYellow.CancelUpdates;
  end;

  FTotalSquareFootage := 0;
  cdsYellow.DisableControls;
  cdsYellow.First;
  while not cdsYellow.eof do
  begin
    FTotalSquareFootage := FTotalSquareFootage +  cdsYellow.FieldByName('SquareFootage').AsFloat;
    cdsYellow.Next;
  end;
  cdsYellow.First;
  cdsYellow.EnableControls;
end;

procedure TfrmYellowDEF.FormShow(Sender: TObject);
begin
  GetData(FJobID);
end;

procedure TfrmYellowDEF.GetData(const aJobID: Integer);
begin
  cdsYellow.Close;
  datYellow.Parameters.ParamByName('JobiD').Value := aJobID;
  cdsYellow.Open;
end;

procedure TfrmYellowDEF.SaveData;
begin
  FTotalSquareFootage := 0;
  cdsYellow.DisableControls;
  cdsYellow.First;
  while not cdsYellow.eof do
  begin
    updYellow.Parameters.ParamByName('JobID').Value := FJobID;
    updYellow.Parameters.ParamByName('ID').Value := cdsYellow.FieldByName('ID').AsInteger;
    updYellow.Parameters.ParamByName('SquareFootage').Value := cdsYellow.FieldByName('SquareFootage').AsFloat;
    updYellow.Execute;
    FTotalSquareFootage := FTotalSquareFootage +  cdsYellow.FieldByName('SquareFootage').AsFloat;
    cdsYellow.Next;
  end;
  cdsYellow.First;
  cdsYellow.EnableControls;
end;

procedure TfrmYellowDEF.tvYellowEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvYellowSquareFootage then AAllow := True;
end;

end.
