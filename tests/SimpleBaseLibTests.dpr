{ Encodes Korean text and decodes it. Python gave the expected values. }
program SimpleBaseLibTests;

{$APPTYPE CONSOLE}

uses
  {$IFDEF UNIX}cwstring,{$ENDIF} SysUtils, SbpIBaseCoder, SbpBase16, SbpBase32, SbpBase58,
  SbpBase64, SbpBase85;

var
  Failures: Integer = 0;

procedure Check(const Name: string; Good: Boolean);
begin
  if Good then
    WriteLn('ok   ', Name)
  else
  begin
    WriteLn('FAIL ', Name);
    Inc(Failures);
  end;
end;

procedure CheckText(const Name: string; const Coder: IBaseCoder; const Expected: string);
var
  Bytes: TBytes;
  Encoded: string;
begin
  Bytes := TEncoding.UTF8.GetBytes(UnicodeString('아띠 스튜디오'));
  Encoded := Coder.Encode(Bytes);
  Check(Name + ': ' + Encoded, Encoded = Expected);
  Check(Name + ' and back',
    TEncoding.UTF8.GetString(Coder.Decode(Encoded)) = UnicodeString('아띠 스튜디오'));
end;

begin
  CheckText('Base16', TBase16.UpperCase, 'EC9584EB9DA020EC8AA4ED8A9CEB9494EC98A4');
  CheckText('Base58', TBase58.Bitcoin, 'kK5VEv2qyKncht8c8opXKRQiM1');
  CheckText('Base64', TBase64.Default, '7JWE652gIOyKpO2KnOuUlOyYpA==');
  CheckText('Ascii85', TBase85.Ascii85, 'm$37iSY.+lMPTWsSElE(m$OR');
  Check('Base32 with padding', TBase32.Rfc4648.Encode(TEncoding.UTF8.GetBytes(
    UnicodeString('아띠 스튜디오')), True) = '5SKYJ245UAQOZCVE5WFJZ24USTWJRJA=');
  Check('Base64 for addresses', TBase64.Url.Encode(TBytes.Create($FB, $FF, $EF)) = '-__v');
  if Failures > 0 then
  begin
    WriteLn(Failures, ' tests failed.');
    Halt(1);
  end;
  WriteLn('All tests passed.');
end.
