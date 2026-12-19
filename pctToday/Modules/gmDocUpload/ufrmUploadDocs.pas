unit ufrmUploadDocs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, JvExExtCtrls, JvImage, ImgList, JvImageList,
  JvExControls, JvComponent, JvImageSquare, cxControls, cxContainer,
  cxEdit, cxImage, cxShellBrowserDialog, JvDialogs, StrUtils, Buttons,
  uPCTSecureForm, Menus, JvMenus, JvComponentBase, JvSystemPopup, ComCtrls,
  JvGradient, DB, ADODB, ShellAPI, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, System.IOUtils, Vcl.AppEvnts, System.UITypes,
  dxUIAClasses;

type
  TfrmUploadJobDocs = class(TPCTSecureForm)
    pnlButtons: TPanel;
    lblJobNum: TLabel;
    edtJobNum: TEdit;
    btnUploadDocs: TBitBtn;
    gbSales: TGroupBox;
    lbSales: TListBox;
    pnlSales: TPanel;
    gbFinal: TGroupBox;
    lbFinal: TListBox;
    pnlFinal: TPanel;
    gbInstall: TGroupBox;
    lbInstall: TListBox;
    pnlInstall: TPanel;
    gbCustSvc: TGroupBox;
    lbCustSvc: TListBox;
    pnlCustSvc: TPanel;
    gbDelivery: TGroupBox;
    lbDelivery: TListBox;
    pnlDelivery: TPanel;
    gbErrors: TGroupBox;
    lbErrors: TListBox;
    pnlErrors: TPanel;
    gbPreview: TGroupBox;
    imgPreview: TcxImage;
    JvOpenDialog1: TJvOpenDialog;
    btnSalesAdd: TBitBtn;
    btnSalesRemove: TBitBtn;
    btnFinalAdd: TBitBtn;
    btnFinalRemove: TBitBtn;
    btnInstallAdd: TBitBtn;
    btnInstallRemove: TBitBtn;
    btnCustSvcAdd: TBitBtn;
    btnCustSvcRemove: TBitBtn;
    btnDeliveryAdd: TBitBtn;
    btnDeliveryRemove: TBitBtn;
    btnErrorsAdd: TBitBtn;
    btnErrorsRemove: TBitBtn;
    gbCustomApps: TGroupBox;
    lbCustomApps: TListBox;
    Panel1: TPanel;
    btnCustomAppsAdd: TBitBtn;
    btnCustomAppsRemove: TBitBtn;
    dbMPCS: TADOConnection;
    qryJob: TADOQuery;
    dsJob: TDataSource;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    gbSolidSurface: TGroupBox;
    lbSolidSurface: TListBox;
    Panel2: TPanel;
    btnSolidSurfaceAdd: TBitBtn;
    btnSolidSurfaceRemove: TBitBtn;
    gbTile: TGroupBox;
    lbTile: TListBox;
    Panel3: TPanel;
    btnTileAdd: TBitBtn;
    btnTileRemove: TBitBtn;
    gbWood: TGroupBox;
    lbWood: TListBox;
    Panel4: TPanel;
    btnWoodAdd: TBitBtn;
    btnWoodRemove: TBitBtn;
    gbCarpet: TGroupBox;
    lbCarpet: TListBox;
    Panel5: TPanel;
    btnCarpetAdd: TBitBtn;
    btnCarpetRemove: TBitBtn;
    qryJobFound: TADODataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnUploadDocsClick(Sender: TObject);
    procedure btnAddFilesClick(Sender: TObject);
    procedure btnRemoveFilesClick(Sender: TObject);
    procedure OnDropFiles(Sender: TObject; Point: TPoint);
    procedure ListBoxOnClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    FJobDocsServer1, FJobDocsServer2: String;
    procedure CopyToFolder(stSubFolder: String; Files: TListBox);
    function ItemExists(aListBox: TListBox; const aItem: string): Boolean;
    procedure SetUploadBoxes;
    procedure GetJobDocsServers;
    function JobFound(const aJobNumPart: String): Boolean;
  protected
    procedure WMDropFiles(var Msg: TMessage); message WM_DROPFILES;
  public
    { Public declarations }
    sCaller, sJobnum: String;

  end;

var
  frmUploadJobDocs: TfrmUploadJobDocs;

implementation

uses uVersioning, ugasBinder, udmGasBinder, udmErrors;

{$R *.dfm}

procedure TfrmUploadJobDocs.FormCreate(Sender: TObject);
begin
  FormRev := '0.9i';
  inherited;
  DragAcceptFiles(Handle, True);
end;

procedure TfrmUploadJobDocs.FormDestroy(Sender: TObject);
begin
  inherited;
  DragAcceptFiles(Handle, False);
end;

procedure TfrmUploadJobDocs.FormShow(Sender: TObject);
begin
  inherited;
  SetUploadBoxes;
  GetJobDocsServers;
  if sJobnum <> '' then
    edtJobNum.Text := sJobnum;
  edtJobNum.SetFocus;
end;

procedure TfrmUploadJobDocs.GetJobDocsServers;
begin
  if not(dmGasBinder.gasBinderPrefs.Active) then dmGasBinder.gasBinderPrefs.Open;
  FJobDocsServer1 := dmGasBinder.gasBinderPrefs.FieldValues['JobDocsServer1'];
  FJobDocsServer2 := dmGasBinder.gasBinderPrefs.FieldValues['JobDocsServer2'];
  dmGasBinder.gasBinderPrefs.Close;
end;

function TfrmUploadJobDocs.ItemExists(aListBox: TListBox;
  const aItem: string): Boolean;
begin
  Result := aListBox.Items.IndexOf(aItem) >= 0;
end;

function TfrmUploadJobDocs.JobFound(const aJobNumPart: String): Boolean;
begin
  Result := False;
  qryJobFound.Close;
  qryJobFound.Parameters.ParamByName('JobNum').Value := aJobNumPart;
  qryJobFound.Open;
  if qryJobFound.RecordCount <> 0 then
    Result := True;
  qryJobFound.Close;
end;

// setup user interface
procedure TfrmUploadJobDocs.SetUploadBoxes;
var
  iGroupWidth, iPreviewWidth, iGroupCount: Integer;
begin
  inherited;
  iGroupWidth   := 114;
//  iPreviewWidth := 445;
  iPreviewWidth := 901;

  if (UpperCase(Self.sCaller) = 'GMERRORREPORTING') or
      (UpperCase(Self.sCaller) = 'GBWORKORDERGRID.FRMWODATAENTRY') then
  begin
    iGroupCount := 1;
    gbErrors.Visible   := True;
    gbSales.Visible    := False;
    gbFinal.Visible    := False;
    gbInstall.Visible  := False;
    gbCustSvc.Visible  := False;
    gbDelivery.Visible := False;
    edtJobNum.Text := sJobNum;
  end
  else
  //if called from Custom Apps Grid
  if (UpperCase(Self.sCaller) = 'CUSTOMAPPS') then
  begin
    iGroupCount := 1;
    gbCustomApps.Visible := True;
    gbErrors.Visible   := False;
    gbSales.Visible    := False;
    gbFinal.Visible    := False;
    gbInstall.Visible  := False;
    gbCustSvc.Visible  := False;
    gbDelivery.Visible := False;
  end
  else
  //if called from Work Order Grid
  if (UpperCase(Self.sCaller) = 'WORKORDER') then
  begin
    iGroupCount := 4;
    gbCustomApps.Visible := False;
    gbErrors.Visible   := False;
    gbSales.Visible    := True;
    gbFinal.Visible    := False;
    gbInstall.Visible  := True;
    gbCustSvc.Visible  := True;
    gbDelivery.Visible := True;
    edtJobNum.Text := self.sJobNum;
  end
  // otherwise not called from external app, run stand alone
  else
  begin
    iGroupCount := 5;
    gbErrors.Visible   := False;
    gbCustomApps.Visible := False;
    gbSales.Visible    := True;
    gbFinal.Visible    := True;
    gbInstall.Visible  := True;
    gbCustSvc.Visible  := True;
    gbDelivery.Visible := True;
  end;
  Self.Width := (iGroupWidth * iGroupCount) + iPreviewWidth;
end;

// accept dropped files
procedure TfrmUploadJobDocs.OnDropFiles(Sender: TObject; Point: TPoint);
begin
  inherited;
end;

// add file from button
procedure TfrmUploadJobDocs.btnAddFilesClick(Sender: TObject);
var
  i: Integer;
begin
  inherited;

  if JvOpenDialog1.Execute then
  begin
    for I := 0 to JvOpenDialog1.Files.Count - 1 do
    begin
      if TComponent(Sender).Name = 'btnSalesAdd' then
        lbSales.AddItem(JvOpenDialog1.Files[i], nil)
      else
      if TComponent(Sender).Name = 'btnFinalAdd' then
        lbFinal.AddItem(JvOpenDialog1.Files[i], nil)
      else
      if TComponent(Sender).Name = 'btnInstallAdd' then
        lbInstall.AddItem(JvOpenDialog1.Files[i], nil)
      else
      if TComponent(Sender).Name = 'btnCustSvcAdd' then
        lbCustSvc.AddItem(JvOpenDialog1.Files[i], nil)
      else
      if TComponent(Sender).Name = 'btnDeliveryAdd' then
        lbDelivery.AddItem(JvOpenDialog1.Files[i], nil)
      else
      if TComponent(Sender).Name = 'btnErrorsAdd' then
        lbErrors.AddItem(JvOpenDialog1.Files[i], nil)
      else
      if TComponent(Sender).Name = 'btnCustomAppsAdd' then
        lbCustomApps.AddItem(JvOpenDialog1.Files[i], nil)
      else
      if TComponent(Sender).Name = 'btnSolidSurfaceAdd' then
        lbSolidSurface.AddItem(JvOpenDialog1.Files[i], nil)
      else
      if TComponent(Sender).Name = 'btnTileAdd' then
        lbTile.AddItem(JvOpenDialog1.Files[i], nil)
      else
      if TComponent(Sender).Name = 'btnWoodAdd' then
        lbWood.AddItem(JvOpenDialog1.Files[i], nil)
      else
      if TComponent(Sender).Name = 'btnCarpetAdd' then
        lbCarpet.AddItem(JvOpenDialog1.Files[i], nil)
    end;    // for
    JvOpenDialog1.Files.Clear;
  end;
end;

// delete selected list box items
procedure TfrmUploadJobDocs.btnRemoveFilesClick(Sender: TObject);
begin
  inherited;

  if TComponent(Sender).Name = 'btnSalesRemove' then
    lbSales.DeleteSelected
  else
  if TComponent(Sender).Name = 'btnFinalRemove' then
    lbFinal.DeleteSelected
  else
  if TComponent(Sender).Name = 'btnInstallRemove' then
    lbInstall.DeleteSelected
  else
  if TComponent(Sender).Name = 'btnCustSvcRemove' then
    lbCustSvc.DeleteSelected
  else
  if TComponent(Sender).Name = 'btnDeliveryRemove' then
    lbDelivery.DeleteSelected
  else
  if TComponent(Sender).Name = 'btnErrorsRemove' then
    lbErrors.DeleteSelected
  else
  if TComponent(Sender).Name = 'btnCustomAppsRemove' then
    lbCustomApps.DeleteSelected
  else
  if TComponent(Sender).Name = 'btnSolidSurfaceRemove' then
    lbSolidSurface.DeleteSelected
  else
  if TComponent(Sender).Name = 'btnTileRemove' then
    lbTile.DeleteSelected
  else
  if TComponent(Sender).Name = 'btnWoodRemove' then
    lbWood.DeleteSelected
  else
  if TComponent(Sender).Name = 'btnCarpetRemove' then
    lbCarpet.DeleteSelected;

  imgPreview.Clear;
end;

function TfrmUploadJobDocs.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmUploadJobDocs.WMDropFiles(var Msg: TMessage);
var
  hDrop: THandle;
  I, J, FileCount, NameLen: Integer;
  S: string;
  ctrl: TWinControl;
begin
  hDrop:= Msg.wParam;
  FileCount:= DragQueryFile (hDrop , $FFFFFFFF, nil, 0);

  for I:= 0 to FileCount - 1 do
  begin
    NameLen:= DragQueryFile(hDrop, I, nil, 0) + 1;
    SetLength(S, NameLen);
    DragQueryFile(hDrop, I, Pointer(S), NameLen);

    ctrl := FindVCLWindow(Mouse.CursorPos);

    if (ctrl is TListBox) then
      if not(ItemExists((ctrl as TListBox),s)) then (ctrl as TListBox).Items.Add(S);

    if (ctrl is TcxImage) then
    begin
      (ctrl as TcxImage).Picture.LoadFromFile(Trim(S));

      for J := 0 to ComponentCount - 1 do
      begin
        if (components[j] is TListBox) then
        begin
          if TListBox(components[j]).Parent.Visible then
            if not(ItemExists(TListBox(components[j]),s)) then TListBox(components[j]).Items.Add(S);
        end;
      end;
    end;
 end;

  DragFinish(hDrop);
end;

// upload the selected documents
procedure TfrmUploadJobDocs.btnUploadDocsClick(Sender: TObject);
var
  intJobNum, j: Integer;
  sJobFolder, stTopFolder, stSubFolder, sPart, sJobID: String;
begin
  inherited;
  // validate the entered jobnumber, provide the folder for uploading to.
  if edtJobNum.text <> '' then
  begin
    // ignore 999 jobs
    if Pos('-', edtJobNum.Text) > 0 then
  	begin
      if StrToInt(LeftStr(edtJobNum.Text, (Pos('-', edtJobNum.Text)-1))) < 1000 then
      begin
        messageDlg('Job Number must be greater than 1000', mtError, [mbOK], 0);
        exit;
      end
    end
    else
    begin
      if StrToInt(edtJobNum.Text) < 1000 then
      begin
        messageDlg('Job Number must be greater than 1000', mtError, [mbOK], 0);
        exit;
      end;
    end;

    if not(JobFound(edtJobNum.Text)) then
    begin
        MessageDlg('Job # not found.', mtError, [mbOK], 0);
        exit;
    end;

    // any source files?
    if (lbSales.Count = 0) and (lbFinal.Count = 0) and (lbInstall.Count = 0) and
        (lbCustSvc.Count = 0) and (lbDelivery.Count = 0) and (lbErrors.Count = 0) and
         (lbCustomApps.Count = 0)  and (lbSolidSurface.Count = 0) and (lbTile.Count = 0) and
          (lbWood.Count = 0) and (lbCarpet.Count = 0) then
    begin
      MessageDlg('No source files specified.', mtError, [mbOK], 0);
      exit;
    end;

    Screen.Cursor:= crHourGlass;
    // is there a part?
    if Pos('-', edtJobNum.Text) = 0 then
    begin
      intJobNum:= StrToInt(edtJobNum.Text);
      sJobFolder := edtJobNum.Text;
      //FIND JOBID
      with qryJob do
      begin
        Close;
        sql.Clear;

        sql.Add(
          'SELECT TOP 1 JD.* , CE.ErrorID, CE.ErrorDocLink, CA.CAID, CA.CustomAppLink '+
          'FROM PCJobData JD '+
          '	LEFT OUTER JOIN (SELECT JobNum, Part, ErrorID ,ErrorDocLink FROM CompanyErrorsViewNEW) CE '+
          '   ON CE.Jobnum = JD.JobNum AND CE.Part= JD.Part '+
          ' LEFT OUTER JOIN (SELECT JobNum, Part, CAID, CustomAppLink FROM CustomApps) CA '+
          '   ON CA.Jobnum = JD.JobNum AND CA.Part= JD.Part '+
          'WHERE JD.JobNum = '''+sJobFolder+''' ');

//        sql.Add(
//          'SELECT JD.* , CE.ErrorID, CE.ErrorDocLink, CA.CAID, CA.CustomAppLink '+
//          'FROM PCJobData JD '+
//          '	LEFT OUTER JOIN (SELECT JobNum, Part, ErrorID ,ErrorDocLink FROM CompanyErrorsViewNEW) CE '+
//          '   ON CE.Jobnum = JD.JobNum AND CE.Part= JD.Part '+
//          ' LEFT OUTER JOIN (SELECT JobNum, Part, CAID, CustomAppLink FROM CustomApps) CA '+
//          '   ON CA.Jobnum = JD.JobNum AND CA.Part= JD.Part '+
//          'WHERE JD.JobNum = '''+sJobFolder+''' AND JD.Part = '''' ');

        Open;
        sJobID := VarNullToString(FieldValues['ID']);
      end;
    end
    else
    begin
      intJobNum := StrToInt(LeftStr(edtJobNum.Text, (Pos('-', edtJobNum.Text)-1)));
      sJobFolder := Copy(edtJobNum.Text, 1, Pos('-', edtJobNum.Text)-1);
      sPart := Copy(edtJobNum.Text, Pos('-', edtJobNum.Text) +1, Length(edtJobNum.Text));
    //FIND JOBID
    with qryJob do
    begin
      Close;
      sql.Clear;
//      sql.Add('SELECT * FROM PCJobData WHERE JobNum = '''+IntToStr(intJobNum)+''' AND Part = '''+sJobFolder+''' ');
      sql.Add(
        'SELECT JD.* , CE.ErrorID, CE.ErrorDocLink, CA.CAID, CA.CustomAppLink '+
        'FROM PCJobData JD '+
        '	LEFT OUTER JOIN (SELECT JobNum, Part, ErrorID ,ErrorDocLink FROM CompanyErrorsViewNEW) CE '+
        '   ON CE.Jobnum = JD.JobNum AND CE.Part= JD.Part '+
        ' LEFT OUTER JOIN (SELECT JobNum, Part, CAID, CustomAppLink FROM CustomApps) CA '+
        '   ON CA.Jobnum = JD.JobNum AND CA.Part= JD.Part '+
        'WHERE JD.JobNum = '''+sJobFolder+''' AND JD.Part = '''+sPart+''' ');

      Open;
      sJobID := VarNullToString(FieldValues['ID']);
    end;

    try
      // if part is numeric, then use job and part (addons)
      j := StrToInt(sJobFolder);
      sJobFolder := edtJobNum.Text;
    except
      // otherwise, part is alpha... it is a split, do not use.
      sJobFolder := IntToStr(intJobNum);
    end;
  end;

    // set job number breakout folder.
    // if job exists in old array, then use that path
    // if the job does not exist in old array, use new array and create job
    // folders
    // test old array
    stTopFolder := FJobDocsServer1;
    stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
    stTopFolder := stTopFolder + '\' + sJobFolder;

    // if destination folder does not exist in old array, then reset to new array
    if not DirectoryExists(stTopFolder) then
    begin
      stTopFolder := FJobDocsServer2;
      stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);

      if not DirectoryExists(stTopFolder) then CreateDir(stTopFolder);
      stTopFolder := stTopFolder + '\' + sJobFolder;
      if not DirectoryExists(stTopFolder) then
      CreateDir(stTopFolder);
    end;

    // copy sales measure docs
    if lbSales.Count > 0 then
    begin
      stSubFolder := stTopFolder + '\Sales\';
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      ShowStatusMsg('Copying Sales Measure Documents...');
      CopyToFolder(stSubFolder, lbSales);
      // update the link field.
      with qryJob do
      begin
        Edit;
        FieldValues['LinkToMeasure'] := stSubFolder;
        FieldValues['Sales_Field_Measure']    := DateToStr(Now);
        FieldValues['Sales_Field_Measure_By'] := gasBinder.UserID;
        Post;
      end;
    end;

    // copy final measure docs
    if lbFinal.Count > 0 then
    begin
      stSubFolder := stTopFolder + '\Final\';
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      ShowStatusMsg('Copying Final Measure Documents...');
      CopyToFolder(stSubFolder, lbFinal);
      // update the link field.
      with qryJob do
      begin
        Edit;
        FieldValues['LinkToMeasure'] := stSubFolder;
        FieldValues['Final_Field_Measure']    := DateToStr(Now);
        FieldValues['Final_Field_Measure_By'] := gasBinder.UserID;
        Post;
      end;
    end;

    // copy install docs
    if lbInstall.Count > 0 then
    begin
      stSubFolder := stTopFolder + '\Install\';
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      ShowStatusMsg('Copying Install Documents...');
      CopyToFolder(stSubFolder, lbInstall);
    end;

   // copy customer service docs
    if lbCustSvc.Count > 0 then
    begin
      stSubFolder := stTopFolder + '\Customer Service\';
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      ShowStatusMsg('Copying Customer Service Documents...');
      CopyToFolder(stSubFolder, lbCustSvc);
    end;

    // copy delivery docs
    if lbDelivery.Count > 0 then
    begin
      stSubFolder := stTopFolder + '\Delivery\';
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      ShowStatusMsg('Copying Delivery Documents...');
      CopyToFolder(stSubFolder, lbDelivery);
    end;

    // copy company error docs
    if lbErrors.Count > 0 then
    begin
      ShowStatusMsg('Copying Company Error Documents...');

      stSubFolder := stTopFolder + '\Company Errors\';
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);

      stSubFolder := stSubFolder + IntToStr(dmErrors.qryErrorDataEntry.FieldValues['ErrorID']);
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);

      Application.ProcessMessages;

      CopyToFolder(stSubFolder, lbErrors);
      // update the link field.
      with dmErrors.qryErrorDataEntry do
      begin
        Edit;
        FieldValues['ErrorDocLink'] := stSubFolder;
        Post;
      end;
    end;

    // copy custom app docs
    if lbCustomApps.Count > 0 then
    begin
      ShowStatusMsg('Copying Custom App Files...');

      stSubFolder := stTopFolder + '\Custom Apps\';
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      Application.ProcessMessages;

      stSubFolder := stSubFolder + IntToStr(qryJob.FieldValues['CAID']);
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      Application.ProcessMessages;

      CopyToFolder(stSubFolder, lbCustomApps);
      // update the link field.
    end;


    // copy Solid Surface docs
    if lbSolidSurface.Count > 0 then
    begin
      ShowStatusMsg('Copying Solid Surface Files...');

      stSubFolder := stTopFolder + '\Solid Surface\';
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      Application.ProcessMessages;

      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      Application.ProcessMessages;

      CopyToFolder(stSubFolder, lbSolidSurface);
      // update the link field.
    end;

    // copy Tile docs
    if lbTile.Count > 0 then
    begin
      ShowStatusMsg('Copying Tile Files...');

      stSubFolder := stTopFolder + '\Tile\';
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      Application.ProcessMessages;

      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      Application.ProcessMessages;

      CopyToFolder(stSubFolder, lbTile);
      // update the link field.
    end;

    // copy Wood docs
    if lbWood.Count > 0 then
    begin
      ShowStatusMsg('Copying Wood Files...');

      stSubFolder := stTopFolder + '\Wood\';
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      Application.ProcessMessages;

      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      Application.ProcessMessages;

      CopyToFolder(stSubFolder, lbWood);
      // update the link field.
    end;

    // copy Carpet docs
    if lbCarpet.Count > 0 then
    begin
      ShowStatusMsg('Copying Wood Files...');

      stSubFolder := stTopFolder + '\Carpet\';
      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      Application.ProcessMessages;

      if not DirectoryExists(stSubFolder) then CreateDir(stSubFolder);
      Application.ProcessMessages;

      CopyToFolder(stSubFolder, lbCarpet);
      // update the link field.
    end;

    MessageDlg('Transfer Complete!', mtInformation, [mbOK], 0);
    lbSales.Clear;
    lbFinal.Clear;
    lbInstall.Clear;
    lbCustSvc.Clear;
    lbDelivery.Clear;
    lbErrors.Clear;
    lbCustomApps.Clear;
    lbSolidSurface.Clear;
    lbTile.Clear;
    lbWood.Clear;
    lbCarpet.Clear;
    imgPreview.Clear;
    imgPreview.Clear;
    edtJobNum.Clear;
    Screen.Cursor:= crDefault;
    ShowStatusMsg('');
  end
  else
    MessageDlg('Please enter a job number.', mtError, [mbOK], 0);

  Screen.Cursor:= crDefault;
  edtJobNum.SetFocus;
end;

// Perform copy
procedure TfrmUploadJobDocs.CopyToFolder(stSubFolder: String; Files: TListBox);
var
  items: String;

  function NewFileName(const aFilename: String): String;
  var
    FileCount: Integer;
    FilePath,FilePrefix,FileSuffix: String;
    TempFileName : String;
  begin
    Result := aFileName;
    FileCount := 1;
    FilePath   := ExtractFilePath(aFilename);
    FilePrefix := TPath.GetFileNameWithoutExtension(aFilename);
    FileSuffix := ExtractFileExt(aFilename);

    repeat
      TempFileName := FilePath+FilePrefix+'('+IntToStr(FileCount)+')'+FileSuffix;
      Result := ExtractFileName(TempFileName);
      Inc(FileCount);

    until not(FileExists(TempFileName));
  end;

begin
  Application.ProcessMessages;

  for Items in Files.Items do
	begin
    if TFile.Exists(stSubFolder+'\'+ExtractFilename(Items)) then
      TFile.Copy(Items,stSubFolder+'\'+ExtractFilename(NewFileName(stSubFolder+'\'+ExtractFilename(Items))))
    else
  	  TFile.Copy(Items,stSubFolder+'\'+ExtractFilename(Items));
  end;
end;

// show picture in preview pane.
procedure TfrmUploadJobDocs.ListBoxOnClick(Sender: TObject);
var
  sFileName, sExt: String;
begin
  inherited;
  sFileName := TListBox(Sender).Items[TListBox(Sender).ItemIndex];
  sExt := UpperCase(ExtractFileExt(sFileName));
  imgPreview.Picture.LoadFromFile(sFileName)
end;

end.
