unit ugbSendEmail;
// implements SMTP email send.  REQUIRES GASBINDER 
// only usable in gasBinder enabled apps!!!
interface
uses
  Windows, Messages, SysUtils, Variants, Classes,
  IdExplicitTLSClientServerBase, IdSMTPBase, idAttachment, idAttachmentFile,
  idBaseComponent, idComponent, idTCPConnection, idTCPClient, idMessage,
  idMessageClient, iDSMTP, udmGasBinder, uGasBinder, pctUserClass;


function SendgbEmail(lstRecipients,                 // list of recips
                     slBody,                        // list of body lines
                     slAttachments: TStringList;    // list of attachments
                     sSubject: String               // string
                     ): Boolean;

implementation

var SMTPClient: TIdSMTP;
    MailMsg: TIdMessage;
    MailAttachment: TIdAttachment;
    sSender : String;

//*****************************************************************************    
// sends email to all individuals in the recipients list
// returns True on success, False on Failure.
// lstRecipients: list of email addresses to send to
// slBody: lines for the body
// slAttachments: list of attachments (full pathnames)
//*****************************************************************************
function SendgbEmail(lstRecipients,slBody,slAttachments: TStringList; 
                   sSubject: String): Boolean;
var     
  sSendAttach: String;
  i: integer;
begin

  if (lstRecipients.Count < 1) then begin
     Result := False;
     Exit;
  end;
    
  Result := True;  //default success    
  try
    SMTPClient := TIdSMTP.Create(nil); 
    MailMsg := TIDMessage.Create(nil);
    MailAttachment := TIDAttachment.Create(nil);

    // Assign SMTP Client Properties
    if not(dmGasBinder.gasBinderPrefs.Active) then dmGasBinder.gasBinderPrefs.Open;

    with dmGasBinder.gasBinderPrefs do begin
      SMTPClient.Host := FieldByName('EmailServerName').AsString; 
      SMTPClient.Port := FieldByName('EmailServerPort').AsInteger;
    end;

    with MailMsg do begin
      // Assign Message Detail Properties
      for i := 0 to lstRecipients.Count - 1 do
        if i = 0 then
          Recipients.EMailAddresses := lstRecipients[i]
        else
          Recipients.EMailAddresses := Recipients.EMailAddresses + ';' + lstRecipients[i];
      From.Name    := pctUser.UserName;
      From.Address := pctUser.Email;
      Subject := sSubject;
      Priority := mpNormal;
      Body := slBody;

      // Add any Attachments
      if (slAttachments <> nil) then
        if (slAttachments.Count > 0) then
          for i := 0 to slAttachments.Count - 1 do
            TIdAttachmentFile.Create(MailMsg.MessageParts, slAttachments[i]);
    end;    // with

    // if already connected, disconnect
    with SMTPClient do begin
      if (Connected) then
        Disconnect;
      Connect;        // re-connect
      Send(MailMsg);  // Send Email
      Disconnect;     // Disconnect Connection
    end;    // with


  except
    Result := False;
    FreeAndNil(SMTPClient);
    FreeAndNil(MailMsg);
    FreeAndNil(MailAttachment);
  end;
end;

end.
