(*****************************************************************************
* ufrmSplashScreen: A status form for displaying Status conditions to user
* This form is NOT a pctSecureForm !!!
* 5/28/06: Created by Dennis Dean 2006
* NOTES:
*     var FormRev is used just for tracking... not implemented in form !!!
==============================================================================
* 2/26/07:DDEAN: Update Release Version 1.1
*    Added a standard progress bar Address as:
*          frmSplashScreen.ProgressBar.~method/property~
------------------------------------------------------------------------------
* 5/28/06:DEAN: Original Release Version 1.0
*****************************************************************************)
unit ufrmSplashScreen;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls;

type
  TfrmSplashScreen = class(TForm)
    memStatus: TMemo;
    ProgressBar: TProgressBar;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure WriteStatusLine(sMsg:String);
  end;

var
  frmSplashScreen: TfrmSplashScreen;
  FormRev: String = '1.1';                 // default version number

implementation

{$R *.dfm}

// write a line to the status memo
procedure TfrmSplashScreen.WriteStatusLine(sMsg:String);
begin
  memStatus.Lines.Add(sMsg);
  Self.Update;
end;


procedure TfrmSplashScreen.FormCreate(Sender: TObject);
begin
  memStatus.Lines.Clear;
end;

end.
