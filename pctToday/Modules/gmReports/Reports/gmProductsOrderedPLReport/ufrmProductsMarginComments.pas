unit ufrmProductsMarginComments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB,
  cxTextEdit, cxMemo, cxDBEdit, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, System.UITypes;

type
  TfrmProductsMarginComments = class(TForm)
    pnlComments: TJvCaptionPanel;
    pnlToolBar: TPanel;
    edtComments: TcxDBMemo;
    datWindowComments: TADODataSet;
    dsComments: TDataSource;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datTileComments: TADODataSet;
    datWoodComments: TADODataSet;
    datCarpetComments: TADODataSet;
    datDesignComments: TADODataSet;
    datCounterTopComments: TADODataSet;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datTileCommentsNewRecord(DataSet: TDataSet);
    procedure datWoodCommentsNewRecord(DataSet: TDataSet);
    procedure datCarpetCommentsNewRecord(DataSet: TDataSet);
    procedure datDesignCommentsNewRecord(DataSet: TDataSet);
    procedure datWindowCommentsNewRecord(DataSet: TDataSet);
    procedure datCounterTopCommentsNewRecord(DataSet: TDataSet);
  private
    FProductID: integer;
    FProductLineID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
  end;

var
  frmProductsMarginComments: TfrmProductsMarginComments;

implementation

{$R *.dfm}

uses udmProductsOrderedPLReport;

{ TfrmWindowMarginComments }

procedure TfrmProductsMarginComments.acCancelExecute(Sender: TObject);
begin
  if dsComments.DataSet.State in [dsEdit, dsInsert] then dsComments.DataSet.Cancel;
end;

procedure TfrmProductsMarginComments.acSaveExecute(Sender: TObject);
begin
  if dsComments.DataSet.State in [dsEdit, dsInsert] then dsComments.DataSet.Post;
end;

procedure TfrmProductsMarginComments.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (dsComments.DataSet.Active) and (dsComments.DataSet.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductsMarginComments.datCarpetCommentsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CarpetID').AsInteger := FProductID;
end;

procedure TfrmProductsMarginComments.datCounterTopCommentsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('CounterTopID').AsInteger := FProductID;
end;

procedure TfrmProductsMarginComments.datDesignCommentsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('DesignID').AsInteger := FProductID;
end;

procedure TfrmProductsMarginComments.datTileCommentsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('TileID').AsInteger := FProductID;
end;

procedure TfrmProductsMarginComments.datWindowCommentsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WindowID').AsInteger := FProductID;
end;

procedure TfrmProductsMarginComments.datWoodCommentsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WoodID').AsInteger := FProductID;
end;

procedure TfrmProductsMarginComments.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if dsComments.DataSet.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      dsComments.DataSet.Post
    else
      dsComments.DataSet.Cancel;
  end;
end;

procedure TfrmProductsMarginComments.FormShow(Sender: TObject);
begin
  if FProductLineID = 3 then
  begin
    dsComments.DataSet := datCounterTopComments;
    datCounterTopComments.Close;
    datCounterTopComments.Parameters.ParamByName('ProductID').Value := FProductID;
    datCounterTopComments.Open;
  end;

  if FProductLineID = 5 then
  begin
    dsComments.DataSet := datTileComments;
    datTileComments.Close;
    datTileComments.Parameters.ParamByName('ProductID').Value := FProductID;
    datTileComments.Open;
  end;

  if FProductLineID = 6 then
  begin
    dsComments.DataSet := datWoodComments;
    datWoodComments.Close;
    datWoodComments.Parameters.ParamByName('ProductID').Value := FProductID;
    datWoodComments.Open;
  end;

  if FProductLineID = 7 then
  begin
    dsComments.DataSet := datCarpetComments;
    datCarpetComments.Close;
    datCarpetComments.Parameters.ParamByName('ProductID').Value := FProductID;
    datCarpetComments.Open;
  end;

  if FProductLineID = 8 then
  begin
    dsComments.DataSet := datWindowComments;
    datWindowComments.Close;
    datWindowComments.Parameters.ParamByName('ProductID').Value := FProductID;
    datWindowComments.Open;
  end;

  if FProductLineID = 9 then
  begin
    dsComments.DataSet := datDesignComments;
    datDesignComments.Close;
    datDesignComments.Parameters.ParamByName('ProductID').Value := FProductID;
    datDesignComments.Open;
  end;
end;

end.
