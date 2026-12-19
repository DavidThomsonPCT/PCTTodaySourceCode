unit ufrmSearch;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, StdCtrls, StrUtils,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxLookAndFeelPainters, cxButtons,
  cxGraphics, cxLookAndFeels, Vcl.AppEvnts, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmSearch = class(TPCTSecureForm)
    Panel1: TPanel;
    edJobNumSearch: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    edPartSearch: TcxTextEdit;
    Label3: TLabel;
    btnAddon: TcxButton;
    btnSearch: TcxButton;
    qryFindJob: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure btnAddonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sNextPart, sNextAddOn : STring;
  end;

var
  frmSearch: TfrmSearch;

implementation
uses udmPctToday, ufrmJobNumRequest;

{$R *.dfm}

procedure TfrmSearch.btnSearchClick(Sender: TObject);
begin
  inherited;

  //Check to see if original Job# exists
  with qryFindJob do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT JobNum FROM PcJobData WHERE JobNum = ''' + edJobNumSearch.Text + ''' ');
    Open;
    if not EOF then
    begin //job exists, proceed!
      //Find Next Part Number
      with qryFindJob do
      begin
        Close;
        SQL.Clear;
        SQL.Add(
          'SELECT TOP(1) ID, Part '+
          'FROM PcJobData '+
          'WHERE JobNum = ''' + edJobNumSearch.Text + ''' '+
          ' AND (Sales_Class = ''Add'') '+
          ' AND (Sales_Class <> ''CC'') '+
          'ORDER BY ID DESC');  //initial job must be created first
        Open;

        if not EOF then
        begin //found existing addons for job
          qryFindJob.Last;
          sNextPart   := qryFindJob.FieldValues['Part'];
          sNextPart   := LeftStr(sNextPart,1);
          sNextPart   := IntToStr(StrToInt(sNextPart) + 1);
          edPartSearch.Text := sNextPart;
        end
        else
        begin //no existing addons found for job
          sNextPart         := '1';
          edPartSearch.Text := sNextPart;
        end;
        sNextAddOn := edJobNumSearch.Text;
      end;
    end
    else
    begin //job doesnt exist, slap user!
      MessageDlg('Unable to locate Job # '''+ edJobNumSearch.Text + ''' in pctToday.  Check your number and try again.' +#13+#10
                + '                 For further assistance, speak to one of our Sales Support Staff.',
                mtInformation, [mbOK],0);
    end;
  end;
end;

procedure TfrmSearch.btnAddonClick(Sender: TObject);
begin
  inherited;
  with frmJobNumRequest do
  begin
    sNextAddOn := self.sNextAddOn;
    sNextPart  := self.sNextPart;
  end;
  self.Close;
end;

procedure TfrmSearch.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;

end;

procedure TfrmSearch.FormShow(Sender: TObject);
begin
  inherited;

  edJobNumSearch.SetFocus;
end;

end.
