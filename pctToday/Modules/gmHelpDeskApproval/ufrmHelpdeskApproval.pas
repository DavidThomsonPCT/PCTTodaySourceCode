unit ufrmHelpdeskApproval;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.ImageList, Vcl.ImgList,
  cxImageList, cxGraphics, Vcl.StdCtrls, Vcl.ExtCtrls, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxImage,
  dxGDIPlusClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet,
  System.UITypes;

type
  TfrmHelpdeskApproval = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnClose: TButton;
    Label1: TLabel;
    btnYes: TButton;
    btnNo: TButton;
    iHappy: TcxImage;
    iSad: TcxImage;
    conAssets: TFDConnection;
    spReOpenHelpDesk: TFDStoredProc;
    procedure btnCloseClick(Sender: TObject);
    procedure btnYesClick(Sender: TObject);
    procedure btnNoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    sHelpdeskID: string;
    sUserHappy: String;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHelpdeskApproval: TfrmHelpdeskApproval;

implementation

{$R *.dfm}

procedure TfrmHelpdeskApproval.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmHelpdeskApproval.btnYesClick(Sender: TObject);
begin
  iHappy.Visible := True;
  iSad.Visible := False;
  sUserHappy := 'Yes';
end;

procedure TfrmHelpdeskApproval.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (StrToIntDef(sHelpdeskID,0) <> 0) then
  begin
    spReOpenHelpDesk.ParamByName('@HELPDESKID').AsInteger := StrToIntDef(sHelpdeskID,0);
    spReOpenHelpDesk.ParamByName('@USERHAPPY').AsString := sUserHappy;
    spReOpenHelpDesk.ExecProc;
  end;
end;

procedure TfrmHelpdeskApproval.FormShow(Sender: TObject);
begin
  sUserHappy := '';
  if Length(ParamStr(1)) <> 0 then
  begin
    sHelpdeskID := ParamStr(1);
    sHelpdeskID := ExtractFileName(sHelpdeskID);
    sHelpdeskID := Copy(sHelpdeskID,1,Pos('.',sHelpdeskID)-1);
    Self.Caption := 'Did we resolve Helpdesk Ticket # '+sHelpdeskID+'?';
  end;
end;

procedure TfrmHelpdeskApproval.btnNoClick(Sender: TObject);
begin
  iHappy.Visible := False;
  iSad.Visible := True;
  sUserHappy := 'No';
end;

end.
