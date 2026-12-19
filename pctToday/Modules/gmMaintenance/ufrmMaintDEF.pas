unit ufrmMaintDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, ActnMan, ActnCtrls,
  Vcl.AppEvnts;

type
  TPCTSecureForm1 = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  PCTSecureForm1: TPCTSecureForm1;

implementation
uses udmMaintenance;

{$R *.dfm}

end.
