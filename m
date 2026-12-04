Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796427756;
	b=Ap2lMxLPyPjFQ48Hc3Gb8GnnN/GNGdXOh/rDxkxSQveVmQlRjjEcC0EoBixpl6SoIskf
	 nPl8DWNe8DtpOBLByv8/PQw1AJa8fQlMDEf2sRuqSywYOzvUW6CekawgG9MWmCOhkf5P/
	 7pYsgrxUJHN+gBETpIMAq4FUX+voG7jEj+SEs/YBexrLmHuHtYkp1Mt3MVMP1EhLdK9zH
	 sNGT7aUkCUiADHQvFgnmlQyVGCuXU7uWrk0MQznSNz0LNeEtAZvj8nI+ihfV3DuNf43dI
	 P8seQGINu2r23QO1XK+9mM+4ZjPQR1R+EhSzg2rYweOLQ2mp5JtzZxlefxk4A+xk3sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Bl+Qi2K2HqXhE6xYHkctvTWNOWu/6Cv592qLsh7rcjg=;
	b=YBgLDO1HLxeBl1lqLRt7voUwQeOzO9vW03riLpT5ToIntnE0FgBcTta5wsZxwzlY0N+c
	 SCWuTJ34q1MaDt6xwGz07+xjMImLgDaImdpe7lhaON/WKFbGhNZyTyayWvlh5k8sF7uvV
	 6chRCdMW+xWdr9g8n+GGAqVH2Qa9Dx90w3a6e1Ifq9TsRKvfN1mLJtqYQvO7TnOBa+Eki
	 wKLmYNenkiG7niEP0GwzNGipnynYZuaDZVYKNYo5FtLwb7rtHutomUtkrczCj9wiW2vG9
	 0ndzYLPLEEDpI7cukloAaSeJ5MAcAP19Ndd8MBgCvf3b9eXZABzZTLI4ps8wmoWsyiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="U/K0IASH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180B5606A322
	for <workflows@vger.kernel.org>; Fri,  4 Dec 2026 23:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 180B5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U/K0IASH
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491846221ffso1285931f8f.3
        for <workflows@vger.kernel.org>; Fri, 04 Dec 2026 15:42:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796427754; cv=none;
        d=google.com; s=arc-20260327;
        b=ehZZrZwaIqtWHvi13MdJBQ5I31WYdfqmQR3ovZcUBEgo+x+NTE5otHaY5t/gKAk4en
         vLjPqCx+sakCvU4bf1ebXe0Hz6iSSTn4mXcqQtkfVhCs5r5Sjsj4Oz4mY8LARmgfP+Dt
         dYnrV5yrpa9yPOvafGfQZyUlJqDgQqMvnjd/NVX3JyNN5btqzfvPfWp1/oWRqt+SVDLu
         AYno02f+0XSwOIWarEmjzSonnBrpiB0l6nbf083irH2nGlZGnW3B+3sQWvZsOKHRmKgs
         tOlSwv759wAQ8LGHuuu6Oa6BNnkUcMtKmnqiEEtIL6FJTe8AuDCtM2fBmlq4gkR2W8kk
         ccYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Bl+Qi2K2HqXhE6xYHkctvTWNOWu/6Cv592qLsh7rcjg=;
        fh=OBCDMzYfdfkfolb1X9XDZ/AlnVZ324miDnc07xNubC0=;
        b=CqMUTopPY0m2ytCVLtsEgxuLJAEMoBhUgAUjELmO45CT9AakwnMhbtBKvWk2rgJeWr
         3Mn5FCoqe/enoyT5c8RCvw1rEcEEzsoBQcdrM4oqGsx86mbk6t0EGREMEIsdA5fF3nSc
         pON6+Ec2dDWwsFweJfU2GJKT22UjZiSh1R356dV65ZQBULWAhyZCaRsgfc/BMw9aE4FJ
         3KmviojQdPT2koTPvEzM0fcPmtYigpV58UOkCrWtXMH7W2fGflpNill8zOpyvtMN4Oko
         LMQNTeRg5RzViOelXme6GjsZIlBITBG754EG1802Dcaff9Yaq5cV2mydfKtk9VPSUg5T
         jWzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796427754; x=1797032554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bl+Qi2K2HqXhE6xYHkctvTWNOWu/6Cv592qLsh7rcjg=;
        b=U/K0IASH02Z+d3durQbpfpi9df1Iz/bq++xa8HAe9YFpOqSwIsInPFj5tAxOlXy+YJ
         WAt9n/CPJaeUY828hGY3QDvKugVCaorrYvZxlASXf9S6llI0aeWjmfbFSqtK+cot5ZP2
         e6OvaSu3PROLff01i9Obp8cl+1iihaWfTwHCszZY1BRM0NfxO0uyWlvh965jtsxPVmn/
         G5Fd4oqGH5gem4895QZInbzz6yiuAdb1fbX71lLSJwk/1Mg6UtB1IrzFAu8Bh5LFsBcd
         A7jDinUuLxpGM0PmZInbfpEp8bCazYxA+PcIyqpV3lYfoz+5pguxneH9cIBsggU7HmzC
         SyNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427754; x=1797032554;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bl+Qi2K2HqXhE6xYHkctvTWNOWu/6Cv592qLsh7rcjg=;
        b=w9UUyFbBqoeku8pZEi6ZPM46IxZQ3ZftYBpqYRl3Tctpf2M2cAUBtn7ncrq0A4LI/u
         LfxwJhF3tglYxCsHpNDrihSIWObfzNbbKNutHMqUdIfBRGJ9ADBsgVXp4C+3KM6eiNl7
         FbSxJj/nuVOnLrjFjfp8z8zt1FTa6XXVaFMWtmVz6O6YHvjQppAyNiPMMFaayN3HZxJA
         EBxRPH6+vvcr4sMg0SyZIdvq/kuyf9EaJLxaYxfswP9120SdCgbqUwmQ1qIF+TWBUWlq
         z9avP3BoFNi26vHh/fPnVOzkwwr5sjE3oK2ISINibGoTYuUN7TA7YaEA3BkeDs/wcno2
         w3bA==
X-Forwarded-Encrypted: i=1; AL+hErFUJvhvir/FD1G30kH6OZbhxMTeQE5rQows5pG5sJP6c0OP8bU3O6yG1kj0++HQHN8vhLcoyiNtvgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtYzPM4wwPPYKfLYjIkRBPiDPtHjZAykys7PO5xRw3zCDhi/20
	bZXzlJ/xpuAstqRUTQIACkF6EIAwdioGL16xtlCJoqh54YQN+6YDABLYh3Dfti84RY0ksSv9pCK
	6z8137qCyyPXed0QIWBXIvGm2IQXOTC69Q5c9GIcH
X-Gm-Gg: AZFdTZcnksmKbQpRoiK2Rxl8dLajWZAPzEhahGzZFgmVjEcgKRKLvyVXOtFGQvYLUZR
	tuXtySkvkhmxxFOGOHWv1Htz6EzEaL8TX5WE5MWcRPMgKS8axTqEeflVqbbFDaymRf6T+7oK5Xh
	0Ft06e/9/TW4ou1ghWfRtfZqi4X46Ap7wcr7Imy+JDKY/CcOJI2ObbvqBZqmdxz9kGkKzTDpGk9
	Oywj3OUo7F8mahUvHEgvbTZ/hqCJ7pdwKprUfECHLTdaufasb4oQAybAec5TNXzRhbCC+7EP2sX
	qBoIXShbB9kmed5nY3kQ543s//PUGjrBoHTTPI5e89R6n8SwYGWn/27i+5a8888ZKlTxSqHKwqE
	tjKtpVJ2Ve/fF6UhVLyN89wkUGpmd4hIQnWHA3EdwKUctV9TNlFUnlUzjZWFfXlAwpzKATW1Co+
	W3XoIBlJxWQZy1JY4gh1enqhiLTC5Ge7jyIXnQaE6MtdIseNHWN2sKYirj+1jY6LhWSy+X/INXO
	WJ6xJ2ov97cjFm+vxxSIlJ5WlSwU3t0jckx
X-Received: by 2002:a5d:5d82:0:b0:493:f3f2:2241 with SMTP id
 ffacd0b85a97d-4d1e92857c1mr7194593f8f.23.1796427754097; Fri, 04 Dec 2026
 15:42:34 -0800 (PST)
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204210253.215808-1-srinivas.eeda@oracle.com>
 <2026120508-duh-stole-5364@gregkh> <2026120528-operation-hangout-e1fd@gregkh>
In-Reply-To: <2026120528-operation-hangout-e1fd@gregkh>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Fri, 4 Dec 2026 15:42:23 -0800
X-Gm-Features: Aa3M54qMsIpXCL85b0Lzjdnq-7vo2X0aM4Cq7AQ_ZDC8ZnpR2PPYG8IpVjfjI7M
Message-ID: <CAKwvOdnysop8C30T69cpU3gqHy9CK766R7hetAeF+shY+xg9-w@mail.gmail.com>
Subject: Re: [PATCH] Documentation: embargoed-hardware-issues: remove Konrad
 from the document
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Srinivas Eeda <srinivas.eeda@oracle.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Daniel Pereira <danielmaraboo@gmail.com>, Carlos Bilbao <carlos.bilbao@kernel.org>, 
	Avadhut Naik <avadhut.naik@amd.com>, Alex Shi <alexs@kernel.org>, 
	Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>, 
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>, 
	Todd Vierling <todd.vierling@oracle.com>, Will Deacon <will@kernel.org>, workflows@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:27=E2=80=AFPM Greg KH <gregkh@linuxfoundation.org>=
 wrote:
>
> From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
>
> Konrad is no longer at Oracle, so remove him from the embargoed hardware
> document until someone else with kernel experience can be added from the
> company.
>
> Reported-by: Srinivas Eeda <srinivas.eeda@oracle.com>
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

Trust is earned to be on this list.  Otherwise who exactly are we
reading into these issues?

Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
>  Documentation/process/embargoed-hardware-issues.rst           | 2 +-
>  .../translations/pt_BR/process/embargoed-hardware-issues.rst  | 4 ++--
>  .../translations/sp_SP/process/embargoed-hardware-issues.rst  | 2 +-
>  .../translations/zh_CN/process/embargoed-hardware-issues.rst  | 2 +-
>  .../translations/zh_TW/process/embargoed-hardware-issues.rst  | 2 +-
>  5 files changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/Documentation/process/embargoed-hardware-issues.rst b/Docume=
ntation/process/embargoed-hardware-issues.rst
> index 2c244a6d1463..70141a35336e 100644
> --- a/Documentation/process/embargoed-hardware-issues.rst
> +++ b/Documentation/process/embargoed-hardware-issues.rst
> @@ -302,7 +302,7 @@ an involved disclosed party. The current ambassadors =
list:
>
>    Canonical    John Johansen <john.johansen@canonical.com>
>    Debian       Ben Hutchings <ben@decadent.org.uk>
> -  Oracle       Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> +  Oracle
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> diff --git a/Documentation/translations/pt_BR/process/embargoed-hardware-=
issues.rst b/Documentation/translations/pt_BR/process/embargoed-hardware-is=
sues.rst
> index ae1fda0880cc..e4db834162db 100644
> --- a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.=
rst
> @@ -306,7 +306,7 @@ A lista atual de embaixadores:
>
>    Canonical     John Johansen <john.johansen@canonical.com>
>    Debian        Ben Hutchings <ben@decadent.org.uk>
> -  Oracle        Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> +  Oracle
>    Red Hat       Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE          Jiri Kosina <jkosina@suse.cz>
>
> @@ -359,4 +359,4 @@ adiciona =C3=A0 lista. Ap=C3=B3s a inscri=C3=A7=C3=A3=
o, o assinante receber=C3=A1 e-mails da lista d
>  e-mail que s=C3=A3o assinados com a chave PGP da lista ou com o certific=
ado S/MIME
>  da lista. O cliente de e-mail do assinante pode extrair a chave PGP ou o
>  certificado S/MIME da assinatura para que o assinante possa enviar e-mai=
ls
> -criptografados para a lista.
> \ No newline at end of file
> +criptografados para a lista.
> diff --git a/Documentation/translations/sp_SP/process/embargoed-hardware-=
issues.rst b/Documentation/translations/sp_SP/process/embargoed-hardware-is=
sues.rst
> index 7d4d694967c7..8625f8b019db 100644
> --- a/Documentation/translations/sp_SP/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/sp_SP/process/embargoed-hardware-issues.=
rst
> @@ -281,7 +281,7 @@ revelada involucrada. La lista de embajadores actuale=
s:
>
>    Canonical    John Johansen <john.johansen@canonical.com>
>    Debian       Ben Hutchings <ben@decadent.org.uk>
> -  Oracle       Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> +  Oracle
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> diff --git a/Documentation/translations/zh_CN/process/embargoed-hardware-=
issues.rst b/Documentation/translations/zh_CN/process/embargoed-hardware-is=
sues.rst
> index c90ecb557811..edbb10a65fdf 100644
> --- a/Documentation/translations/zh_CN/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/zh_CN/process/embargoed-hardware-issues.=
rst
> @@ -185,7 +185,7 @@ CVE=E5=88=86=E9=85=8D
>
>    Canonical    John Johansen <john.johansen@canonical.com>
>    Debian       Ben Hutchings <ben@decadent.org.uk>
> -  Oracle       Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> +  Oracle
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> diff --git a/Documentation/translations/zh_TW/process/embargoed-hardware-=
issues.rst b/Documentation/translations/zh_TW/process/embargoed-hardware-is=
sues.rst
> index 611247c816f4..a16e05d9800c 100644
> --- a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.=
rst
> @@ -222,7 +222,7 @@ CVE=E5=88=86=E9=85=8D
>
>    Canonical    John Johansen <john.johansen@canonical.com>
>    Debian       Ben Hutchings <ben@decadent.org.uk>
> -  Oracle       Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> +  Oracle
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> --
> 2.56.1
>


--=20
Thanks,
~Nick Desaulniers
