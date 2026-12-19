unit ufrmReinstateAdd;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxSkinsCore, ComCtrls, cxControls, cxContainer, cxEdit,
  cxTextEdit, StdCtrls, ExtCtrls, ToolWin, uGASBinder,uPCTSecureForm,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, dxCore, cxDateUtils, System.UITypes;

type
  TfrmReinstateAdd = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton2: TToolButton;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    edJobnum: TcxTextEdit;
    edPart: TcxTextEdit;
    Label3: TLabel;
    edReCommittedDelDT: TcxDateEdit;
    lblServices: TLabel;
    cbServices: TcxComboBox;
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sReID, sJobID, sReComDel, sJobNum, sPart, sSalesClass, sContractor : string;
  end;

var
  frmReinstateAdd: TfrmReinstateAdd;

implementation
uses ufrmDeliverySchedule;

{$R *.dfm}

procedure TfrmReinstateAdd.btnPostClick(Sender: TObject);
var
  sSql1, sJobName, sJobLocation, sSalesInit, sLFSize, sComDelDT : String;
  sStreetNum, sStreetName, sServices : String;
  sLF_Size_Final, sRegion, sInstallCrew, sProjectSuper, sOfficePhone, sCellPhone : String;
begin
  inherited;

  sReComDel := edReCommittedDelDT.Text;
  sServices := cbServices.Text;
  sSalesClass := 'RE';

  with frmDeliverySchedule.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add(
      'SELECT '+
      '   JD.ID '+
      '  ,JD.JobNum '+
      '  ,Part '+
      '  ,Sales_Class '+
      '  ,Committed_Delivery_Date '+
      '  ,Contractor '+
      '  ,Job_Name '+
      '  ,CTL.Street_Num '+
      '  ,CTL.Street_Name '+
      '  ,Job_Location '+
      '  ,DeliveryStage '+
      '  ,Services '+
      '  ,LF_Size_Final '+
      '  ,Region '+
      '  ,InstallCrew '+
      '  ,ProjectSuper '+
      '  ,OfficePhone '+
      '  ,CellPhone '+
      'FROM PCJobData JD '+
      '  INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID '+
      'WHERE JD.JobNum = ''' + edJobNum.Text + '''');

    if edPart.Text <> '' then SQL.Add('AND JD.Part = ''' + edPart.Text + '''');
    Open;
    if RecordCount < 1 then
    begin
      MessageDlg('Job # and Part not found. '+#13+#10+'Please try again.', mtWarning, [mbOK], 0);
      edJobNum.Clear;
      edPart.Clear;
      edJobNum.SetFocus;
      exit;
    end
    else
    begin
      sJobID := VarToStr(FieldValues['ID']);
      sJobNum := VarToStr(FieldValues['Jobnum']);
      sPart := VarToStr(FieldValues['Part']);
      sContractor := VarToStr(FieldValues['Contractor']);
      sStreetNum := VarToStr(FieldValues['Street_Num']);
      sJobName := VarToStr(FieldValues['Job_Name']);
      sStreetName := VarToStr(FieldValues['Street_Name']);
      sJobLocation := VarToStr(FieldValues['job_location']);

      sLF_Size_Final := VarToStr((FieldValues['LF_Size_Final']));
      if Length(sLF_Size_Final) = 0 then sLF_Size_Final := 'NULL';

      sRegion := VarToStr((FieldValues['Region']));
      if Length(sRegion) = 0 then sRegion := 'NULL';

      sInstallCrew := VarToStr((FieldValues['InstallCrew']));
      sProjectSuper := VarToStr((FieldValues['ProjectSuper']));
      sOfficePhone := VarToStr((FieldValues['OfficePhone']));
      sCellPhone  := VarToStr((FieldValues['CellPhone']));

    //INSERT RECORD
    sSql1 :=
      ' INSERT into Reinstates ( '+
      '  JobID, '+
      '  JobNum, '+
      '  Part, '+
      '  Sales_Class, '+
      '  Committed_Delivery_Date, '+
      '  Contractor, '+
      '  Job_Name, '+
      '  Street_Num, '+
      '  Street_Name, '+
      '  job_location, '+
      '  DeliveryStage, '+
      '  Services, '+
      '  LF_Size_Final, '+
      '  Region, '+
      '  InstallCrew, '+
      '  ProjectSuper, '+
      '  OfficePhone, '+
      '  CellPhone) '+
      ' VALUES ('+
          sJobID+', '+
          sJobNum+', '+
          QuotedStr(sPart)+', '+
          QuotedStr('RE')+', '+
          QuotedStr(sReComDel)+', '+
          QuotedStr(sContractor)+', '+
          QuotedStr(sJobName)+', '+
          QuotedStr(sStreetNum)+', '+
          QuotedStr(sStreetName)+', '+
          QuotedStr(sJobLocation)+', '+
          QuotedStr('0 - Need To Process')+', '+
          QuotedStr(sServices)+', '+
          sLF_Size_Final+', '+
          sRegion+', '+
          QuotedStr(sInstallCrew)+', '+
          QuotedStr(sProjectSuper)+', '+
          QuotedStr(sOfficePhone)+', '+
          QuotedStr(sCellPhone)+' )';

      frmDeliverySchedule.ADOCommand1.CommandText := sSql1;
      frmDeliverySchedule.ADOCommand1.Execute;
    end;
  Self.Close;
  end;
end;

procedure TfrmReinstateAdd.FormCreate(Sender: TObject);
begin
  FormRev := '0.0d';
  inherited;

end;

end.
