unit ufrmChangePart;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, StdCtrls,
  ExtCtrls, ComCtrls, ToolWin, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.AppEvnts, dxUIAClasses;

type
  TfrmChangePart = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    Panel1: TPanel;
    Label1: TLabel;
    cbPart: TcxDBComboBox;
    procedure cbPartEnter(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbPartPropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobNum, sPart, sWONum, sJobID : String;
  end;

var
  frmChangePart: TfrmChangePart;

implementation
uses ufrmWorkOrder, udmWorkorder;

{$R *.dfm}

procedure TfrmChangePart.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmWorkOrder.qryChangePart.Cancel;
end;

procedure TfrmChangePart.btnPostClick(Sender: TObject);
var sNewJobID, sSql1 : String;
begin
  inherited;
  Toolbar1.SetFocus;
  with dmWorkOrder.qryChangePart do begin
    Post;
  end;

  //find new JobID from Jobs table
  with dmWorkOrder.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT ID from PCJobData where JobNum = '''+sJobNum+''' and Part = '''+cbPart.Text+''' ');
    Open;
    sNewJobID := dmWorkOrder.qrySearch.FieldValues['ID'];
  end;

  //update JobID in workorder table
  sSql1 := ' UPDATE workorder SET woJobID = '''+sNewJobID+''' WHERE wonum = '''+sWOnum+''' ';
  dmWorkOrder.ADOCommand1.CommandText := sSql1;
  dmWorkOrder.ADOCommand1.Execute;
//  frmWoDataEntry.sJobID := sNewJobID;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;  

end;

procedure TfrmChangePart.cbPartEnter(Sender: TObject);
begin
  inherited;
//Lookup and populate Part drop down.
  with cbPart do begin
    Properties.Items.Clear;
    Clear;
  end;    // with

  // get all jobs w/this part.
  with dmWorkOrder.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT Part FROM PCJobData WHERE JobNum = ''' + sJobNum +
            ''' AND Part <> '''' AND Part IS NOT NULL ORDER BY Part');
    Open;
    First;
    while not Eof do begin
      cbPart.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmChangePart.cbPartPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmChangePart.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;

end;

procedure TfrmChangePart.FormShow(Sender: TObject);
begin
  inherited;
  with dmWorkorder.qryChangePart do begin
    Close;
    sql.Clear;
    sql.Add('SELECT Part from workorder where wonum = '''+sWOnum+''' ');
    Open;
  end;
end;

end.
