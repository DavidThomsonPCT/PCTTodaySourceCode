unit ufrmRepChange;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxDBEdit, StdCtrls, ToolWin, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.AppEvnts;

type
  TfrmRepChange = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    Label1: TLabel;
    Label2: TLabel;
    edSalesInitial: TcxDBComboBox;
    edNewSalesInitial: TcxDBComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure edSalesInitialEnter(Sender: TObject);
    procedure edNewSalesInitialEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID : String;
  end;

var
  frmRepChange: TfrmRepChange;

implementation
uses udmLeads, ufrmLeads;

{$R *.dfm}

procedure TfrmRepChange.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmLeads.qryDateChange.Cancel;
end;

procedure TfrmRepChange.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmLeads.qryDateChange do begin
    Post;
  end;
  self.Close;
end;

procedure TfrmRepChange.edNewSalesInitialEnter(Sender: TObject);
begin
  inherited;
  with dmLeads.qrySearch do begin
    // populate sales rep list
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM SalesReps WHERE Active = ''True'' AND LastJob <> -1 ORDER BY Name');
    Open;
    while not Eof do begin
      edNewSalesInitial.Properties.Items.Add(Trim(FieldByName('SalesRep').AsString));
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmRepChange.edSalesInitialEnter(Sender: TObject);
begin
  inherited;
  with dmLeads.qrySearch do begin
    // populate sales rep list
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM SalesReps WHERE Active = ''True'' AND LastJob <> -1 ORDER BY Name');
    Open;
    while not Eof do begin
      edSalesInitial.Properties.Items.Add(Trim(FieldByName('SalesRep').AsString));
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmRepChange.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;

end;

procedure TfrmRepChange.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmLeads.qryDateChange do begin
    Close;
    sql.Clear;
    sql.Add(' SELECT * from PCJOBDATA where ID = '''+sJobID+''' ');
    Open;
  end;
end;

end.
