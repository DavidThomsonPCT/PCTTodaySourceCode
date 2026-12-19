unit ufrmFindContractor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ADODB, Grids, ExtCtrls, Buttons,
  Provider, DBClient, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridTableView,
  cxGridCustomTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmFindContractor = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    qryContractor: TADODataSet;
    dsContractor: TDataSource;
    btnOk: TButton;
    btnCancel: TButton;
    Label2: TLabel;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    edtName: TEdit;
    tvName: TcxGridDBColumn;
    tvStreet_Number: TcxGridDBColumn;
    tvStreet_Name: TcxGridDBColumn;
    tvCity: TcxGridDBColumn;
    tvZip: TcxGridDBColumn;
    tvLicenseNumber: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styBold: TcxStyle;
    styOdd: TcxStyle;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure edtNameEnter(Sender: TObject);
    procedure edtNameExit(Sender: TObject);
    procedure edtNameKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    ContractorID: integer;
    ContractorName : String;
  public
    { Public declarations }
  end;

function FindContractor(AArgs: String; var AContractorID: integer; var AContractorName: String): Boolean;

implementation

{$R *.dfm}

function FindContractor(AArgs: String; var AContractorID: integer; var AContractorName: String): Boolean;
var
  frmFindContractor: TfrmFindContractor;
begin
  Result := false;
  AContractorID  := 0;
  AContractorName := '';

  frmFindContractor := TfrmFindContractor.Create(Application);
  with frmFindContractor do
  begin
    edtName.Text := aArgs;
    try
      qryContractor.Close;
      qryContractor.Parameters.ParamByName('SEARCH').Value := edtName.Text;
      qryContractor.Open;
      if qryContractor.RecordCount = 1 then
      begin
        AContractorID   := qryContractor.FieldByName('ID').AsInteger;
        AContractorName := qryContractor.FieldByName('Name').AsString;
        Result := true;
      end else
      begin
        if ShowModal = mrOk then
        begin
          AContractorID := ContractorID;
          AContractorName := ContractorName;
          Result := true;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindContractor.tvDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindContractor.edtNameEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindContractor.edtNameExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindContractor.edtNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryContractor.Close;
    qryContractor.Parameters.ParamByName('SEARCH').Value := edtName.Text;
    qryContractor.Open;
    if (qryContractor.RecordCount > 0) then
    begin
      grd.SetFocus;
      btnOK.Enabled := true;
    end;
  end;
end;

procedure TfrmFindContractor.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryContractor.Active then qryContractor.Close;
end;

procedure TfrmFindContractor.btnOkClick(Sender: TObject);
begin
  ContractorID   := qryContractor.FieldByName('ID').AsInteger;
  ContractorName := qryContractor.FieldByName('Name').AsString;
  ModalResult := mrOk;
end;

{ User selected a row on the grid, act as if OK pressed }
end.
