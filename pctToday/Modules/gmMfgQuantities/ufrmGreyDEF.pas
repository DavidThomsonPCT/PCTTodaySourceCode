unit ufrmGreyDEF;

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
  TfrmGreyDEF = class(TForm)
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
    dsGrey: TDataSource;
    tvGrey: TcxGridDBTableView;
    lvGrey: TcxGridLevel;
    grdGrey: TcxGrid;
    tvGreyRecId: TcxGridDBColumn;
    tvGreyID: TcxGridDBColumn;
    tvGreyDescription: TcxGridDBColumn;
    tvGreyJobID: TcxGridDBColumn;
    tvGreySquareFootage: TcxGridDBColumn;
    tvGreySheetCount: TcxGridDBColumn;
    Panel1: TPanel;
    datGrey: TADODataSet;
    dspGrey: TDataSetProvider;
    cdsGrey: TClientDataSet;
    cdsGreyID: TIntegerField;
    cdsGreyDescription: TStringField;
    cdsGreyJobID: TIntegerField;
    cdsGreySquareFootage: TFloatField;
    cdsGreySheetCount: TFloatField;
    updGrey: TADOCommand;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure tvGreyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cdsGreyCalcFields(DataSet: TDataSet);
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
  frmGreyDEF: TfrmGreyDEF;

implementation

{$R *.dfm}

uses udmPartsQtyDataEntry;

{ TfrmGrey }

procedure TfrmGreyDEF.acCancelExecute(Sender: TObject);
begin
  cdsGrey.CancelUpdates;
  GetData(FJobID);
end;

procedure TfrmGreyDEF.acSaveExecute(Sender: TObject);
begin
  if cdsGrey.State in [dsInsert,dsEdit] then cdsGrey.Post;
  SaveData;
  GetData(FJobID);
end;

procedure TfrmGreyDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    (cdsGrey.Active) and ((cdsGrey.State in [dsInsert,dsEdit]) or (cdsGrey.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmGreyDEF.cdsGreyCalcFields(DataSet: TDataSet);
begin
  if DataSet.FieldByName('SquareFootage').AsFloat > 0 then
  begin
    DataSet.FieldByName('SheetCount').AsFloat :=
      DataSet.FieldByName('SquareFootage').AsFloat / 32;
  end;
end;

procedure TfrmGreyDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsGrey.State in [dsInsert,dsEdit] then cdsGrey.Post;

  if ((cdsGrey.State in [dsInsert,dsEdit]) or (cdsGrey.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveData
    else
      cdsGrey.CancelUpdates;
  end;

  FTotalSquareFootage := 0;
  cdsGrey.DisableControls;
  cdsGrey.First;
  while not cdsGrey.eof do
  begin
    FTotalSquareFootage := FTotalSquareFootage +  cdsGrey.FieldByName('SquareFootage').AsFloat;
    cdsGrey.Next;
  end;
  cdsGrey.First;
  cdsGrey.EnableControls;
end;

procedure TfrmGreyDEF.FormShow(Sender: TObject);
begin
  GetData(FJobID);
end;

procedure TfrmGreyDEF.GetData(const aJobID: Integer);
begin
  cdsGrey.Close;
  datGrey.Parameters.ParamByName('JobiD').Value := aJobID;
  cdsGrey.Open;
end;

procedure TfrmGreyDEF.SaveData;
begin
  FTotalSquareFootage := 0;
  cdsGrey.DisableControls;
  cdsGrey.First;
  while not cdsGrey.eof do
  begin
    updGrey.Parameters.ParamByName('JobID').Value := FJobID;
    updGrey.Parameters.ParamByName('ID').Value := cdsGrey.FieldByName('ID').AsInteger;
    updGrey.Parameters.ParamByName('SquareFootage').Value := cdsGrey.FieldByName('SquareFootage').AsFloat;
    updGrey.Execute;
    FTotalSquareFootage := FTotalSquareFootage +  cdsGrey.FieldByName('SquareFootage').AsFloat;
    cdsGrey.Next;
  end;
  cdsGrey.First;
  cdsGrey.EnableControls;
end;

procedure TfrmGreyDEF.tvGreyEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvGreySquareFootage then AAllow := True;
end;

end.
