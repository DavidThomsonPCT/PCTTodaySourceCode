unit ufrmPickProject;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Vcl.StdCtrls, dxmdaset,
  Data.Win.ADODB, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, dxUIAClasses;

type
  TfrmPickProject = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    cbContractorID: TcxDBLookupComboBox;
    cbProjectID: TcxDBLookupComboBox;
    qryContractors: TADODataSet;
    dsContractors: TDataSource;
    qryProjects: TADODataSet;
    dsProjects: TDataSource;
    datBuilderProject: TdxMemData;
    dsBuilderProject: TDataSource;
    btnCreate: TButton;
    datBuilderProjectContractorID: TIntegerField;
    datBuilderProjectProjectID: TIntegerField;
    procedure FormShow(Sender: TObject);
    procedure btnCreateClick(Sender: TObject);
  private
    FContractorID: integer;
    FProjectID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write FContractorID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmPickProject: TfrmPickProject;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmContractAmendmentDEF;

procedure TfrmPickProject.btnCreateClick(Sender: TObject);
var
  frmContractAmendmentDEF: TfrmContractAmendmentDEF;
begin
  FProjectID := datBuilderProject.FieldByName('ProjectID').AsInteger;

  frmContractAmendmentDEF := TfrmContractAmendmentDEF.Create(Self);
  try
    frmContractAmendmentDEF.UserID := FUserID;
    frmContractAmendmentDEF.ProjectID := FProjectID;
    frmContractAmendmentDEF.ShowModal;
  finally
    frmContractAmendmentDEF.Release;
  end;
  Close;
end;

procedure TfrmPickProject.FormShow(Sender: TObject);
begin
  datBuilderProject.CLose;
  datBuilderProject.Open;

  qryContractors.Close;
  qryContractors.Open;

  qryProjects.Close;
  qryProjects.Open;
end;

end.
