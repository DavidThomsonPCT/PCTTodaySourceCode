unit ufrmDashboard;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.Buttons, Vcl.ExtCtrls, System.UITypes;

type
  TfrmDashboard = class(TForm)
    Panel1: TPanel;
    btnDoors: TSpeedButton;
    btnEtiger: TSpeedButton;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    edJobNum: TEdit;
    ToolButton2: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure btnDoorsClick(Sender: TObject);
    procedure btnDrawerBoxesClick(Sender: TObject);
    procedure btnSheetGoodsClick(Sender: TObject);
    procedure btnEtigerClick(Sender: TObject);
  private
    { Private declarations }
    function GetUserFromWindows: string;
  public
    { Public declarations }
    sJobID, sJobNumFull, sUser, sAllow, sAllowFP, sFilePath : String;
  end;

var
  frmDashboard: TfrmDashboard;

implementation

{$R *.dfm}

uses udmMain, ufrmDoors, ufrmDrawers, ufrmEtiger, ufrmSheetGoods;

procedure TfrmDashboard.btnDoorsClick(Sender: TObject);
begin
  if edJobNum.Text = '' then
  begin
    MessageDlg('Please enter a Job# before you begin.', mtError, [mbOK], 0);
    exit;
  end;

  sJobNumFull := edJobNum.Text;

//CHECK IF PARTS EXIST IN THE TABLE, ASK USER TO DELETE AND CONTINUE OR RE-ENTER ANOTHER JOB #
  with dmMain.qryExtraQry do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ProTable WHERE jobnum = '''+edJobNum.Text+''' ');
    Open;
//    if RecordCount > 0 then
//    begin
//      if (MessageDlg('Doors and Drawer Faces exist for this Job. Would you like to overwrite them?', mtConfirmation, [mbYes, mbNo], 0) in [mrYes]) then
//      begin
//        dmMain.cmdJobInfo.CommandText := 'DELETE FROM ProTable WHERE jobnum = '''+edJobNum.Text+''' ';
//        dmMain.cmdJobInfo.Execute;
//        btnDoors.Click;
//      end
//    end
//    else

    //load the Doors form
    if frmDoors = nil then
    begin
      Application.CreateForm(TfrmDoors, frmDoors);

      with frmDoors do
      begin
        frmDoors.sJobNumFull := self.sJobNumFull;
        ShowModal;
      end;
      FreeAndNil(frmDoors);
    end;
  end;
end;

procedure TfrmDashboard.btnDrawerBoxesClick(Sender: TObject);
begin
  if edJobNum.Text = '' then
  begin
    MessageDlg('Please enter a Job# before you begin.', mtError, [mbOK], 0);
    exit;
  end;

  sJobNumFull := edJobNum.Text;


//CHECK IF PARTS EXIST IN THE TABLE, ASK USER TO DELETE AND CONTINUE OR RE-ENTER ANOTHER JOB #
  with dmMain.qryExtraQry do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ProTable_Boxes WHERE jobnum = '''+edJobNum.Text+''' ');
    Open;
    if RecordCount > 0 then
    begin
      if (MessageDlg('Drawer Boxes exist for this Job. Would you like to overwrite them?', mtConfirmation, [mbYes, mbNo], 0) in [mrYes]) then
      begin
        dmMain.cmdJobInfo.CommandText := 'DELETE FROM ProTable_Boxes WHERE jobnum = '''+edJobNum.Text+''' ';
        dmMain.cmdJobInfo.Execute;
//        btnDrawerBoxes.Click;
      end
    end
    else
    //load the Drawers form
    if frmDrawers = nil then
    begin
      Application.CreateForm(TfrmDrawers, frmDrawers);

      with frmDrawers do
      begin
        frmDrawers.sJobNumFull := self.sJobNumFull;
        ShowModal;
      end;
      FreeAndNil(frmDrawers);
    end;
  end;
end;

procedure TfrmDashboard.btnEtigerClick(Sender: TObject);
begin
  if edJobNum.Text = '' then
  begin
    MessageDlg('Please enter a Job# before you begin.', mtError, [mbOK], 0);
    exit;
  end;

  GetUserFromWindows;

  sAllow := 'True';
  sJobNumFull := edJobNum.Text;

  //show new grid of parts in workings table
  Screen.Cursor := crHourGlass;
  try
    if frmEtiger = nil then Application.CreateForm(TfrmEtiger, frmEtiger);

    with frmEtiger do
    begin
      frmEtiger.sJobNumFull := self.sJobNumFull;
      frmEtiger.sFilePath   := self.sFilePath;
      frmEtiger.sAllow      := self.sAllow;
      frmEtiger.ShowModal;
    end;
  finally
    FreeAndNil(frmEtiger);
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmDashboard.btnSheetGoodsClick(Sender: TObject);
var
  sJobNum, sPart : String;
begin
  if edJobNum.Text = '' then
  begin
    MessageDlg('Please enter a Job# before you begin.', mtError, [mbOK], 0);
    exit;
  end;

  sJobNumFull := edJobNum.Text;

  // check for part
  if Pos('-', edJobNum.Text) <> 0 then
  begin
    sJobNum := Copy(edJobNum.Text, 0, Pos('-', edJobNum.Text)-1);
    sPart   := Copy(edJobNum.Text, Pos('-', edJobNum.Text)+1, Length(edJobNum.Text));
  end
  else
    sJobNum := edJobNum.Text;

  //GET JOB ID
  with dmMain.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM PCJobData WHERE JobNum = '''+sJobNum+''' and Part = '''+sPart+''' ');
    Open;
    sJobID := FieldByName('ID').AsString;

    if sJobID = '' then
    begin
      MessageDlg('Job number not found.'+#13+#10+'    Please try again.', mtError, [mbOK], 0);
      edJobNum.SetFocus;
      exit;
    end;
  end;

  //CHECK IF PARTS EXIST IN THE TABLE, ASK USER TO DELETE AND CONTINUE OR RE-ENTER ANOTHER JOB #
  with dmMain.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM JobMaterials WHERE (jobID = '''+sJobID+''') ');
    Open;
    if RecordCount > 0 then
    begin
      if (MessageDlg('Sheet Goods exist for this Job. Would you like to overwrite them?', mtConfirmation, [mbYes, mbNo], 0) in [mrYes]) then
      begin
        dmMain.adoCommand2.CommandText := 'DELETE FROM JobMaterials WHERE jobID = '''+sJobID+''' ';
        dmMain.adoCommand2.Execute;
//        btnSheetGoods.Click;
      end
    end
    else

    //load the SheetGoods form
    if frmSheetGoods = nil then
    begin
      Application.CreateForm(TfrmSheetGoods, frmSheetGoods);

      with frmSheetGoods do
      begin
        frmSheetGoods.sJobID := self.sJobID;
        frmSheetGoods.sJobNumFull := self.sJobNumFull;
        ShowModal;
      end;
      FreeAndNil(frmSheetGoods);
    end;
  end;
end;

procedure TfrmDashboard.FormShow(Sender: TObject);
var
  sJobNum : String;
begin
  Toolbar1.SetFocus;

  sFilePath := 'C:\Planit\Reports\cutlist.mdb';

  // now open the access mdb file
  with dmMain.connMDB do
  begin
    Close;
    ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=' + sFilePath;
    Open;
  end;    // with

  //find Job Info
  with dmMain.qryParser do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Job ');
    Open;
    sJobNum := FieldByName('Job Number').AsString;
  end;

  if sJobNum = '' then
  begin
    MessageDlg('Please add Job Number to CabnetWare file.', mtWarning, [mbOK], 0);
    exit;
  end;
  edJobNum.Text := sJobNum;

  sAllow    := 'False';
  sAllowFP  := 'False';
end;

function TfrmDashboard.GetUserFromWindows: string;
begin
  Result := GetEnvironmentVariable('USERNAME');
end;

end.
