Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529400;
	b=DWIM1SbLs0ifLwxQ4+cjsD5y5R3nUVDjYYjNkbw/IW3HbhdS6CwOVOSsK75kTWKIkl0m
	 luL2Yr/1qmYqAjly3WE6CYnj34Krwjlq9H6FkJJWMf6zURvsduqItufg1qhqBacAHsyjt
	 vzh6ArbIOcuUqkCLurzfdIQXNlyovBhyG9JQaqeeFAIBVvYCg2LXKGPTzK4u41f/M9IK/
	 N7gwhMjWE0tS31Wr98V0XUQo+gKXZBL8PsbX51sntUmRzb/2ihRUn0g1YMr6HtHLI4osp
	 LbP2fAralMiPY0XGc2aZVl6faH+0nqsxbJOFHlSTDEpW/QpZqvuORYkMwIbUmOclTBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
	b=3UWvKViHNMBz9QNNb/m+x9GehcO8w1RnOGoX5S85Fmdk7trKTktMCCCF+jYD8Zg6c28c
	 /oNIU2ZNu5Uru0hW/IIpWoak8Xvn9wVkyrCkhJ84sMsGpyFOJ8hdH8D58hMRMY/PTNHek
	 aD6eKL3UHdc3sKasVudrh7KVgHEhTRkF5CGe7XHDbjua8Fay87CxkKiyd90SIEW0GIVLS
	 tdRx6/5dPSO/+cj6fl/q+ny3wolnq3Nwl4me5MKmu8fFyTHe/0Y3pdflN50NVAXWVPtzF
	 ek0WVCoVfiI4WOcHlYIY5/3GsrEeeFLUsneTFVCCUNPxAlC2UWyajmbx3raXKIna8BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="AoNWq/Ff";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33B6606A32C
	for <workflows@vger.kernel.org>; Thu, 17 Dec 2026 17:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33B6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AoNWq/Ff
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8106215e9.3
        for <workflows@vger.kernel.org>; Thu, 17 Dec 2026 09:43:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529398; cv=none;
        d=google.com; s=arc-20260327;
        b=hdD/217+V19tfiHDSIRfRG6YXfxorlnJtS52ykNxeWg6HPQXuLkzbIBvNlZWkST+Y7
         iGiCpMhaYNAgWWgNWKWBwfi092ZsW5r8xJG/duQ/lxtiB+rkUoJQ72mk+cBD+6/iJWrf
         2dmW9xoZasrQzZmBq5tV5LN8TZHdpSVcjbv7/zTRdoMvuf+DMFOzzH4vDQM7I25UvLhK
         0ALrSdNaq+lhc/lJFrELYmkdHUM5Y8UegpD96OWwoKCbnpJIWTI7I1COlFW503TZbDDD
         3BQQowWZ+hGw4saP4fd+0C99Mof3Z9AP6U6KK+148IpVVnJi2F8FOSQhdPmhbQMpNBsD
         7mqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
        fh=uQsCv533ksb6Clp3niAMwGWpUTJFLOcQDGsBofpAu18=;
        b=J0TFV7c9888f/qeQN0wolQluwsf9ht8/xQKDjg5Q/3mDquLVIpvZj6k5EXvJU6Ntsc
         2Gy8RKJjeusNhhZtvn9Og25rzjO64A14rpGFqeoLOqH1m6c7Zp/IimBPcFsjaA2AYLm8
         OtXH43vbD64p+SlLY0UvDOamuyelYnrK5LreTs/qY9NLhh6ns2O9FChwULTQZ+qH8voC
         dkEUxgLDg0QcT5ZmLhx19Faa/yF3XBdG5T+CL9AXmf4TsaqX1bB6yNhB32v3HUzsK/Jy
         iONylE4n5tvshQdKdajGFGRISEUIXJKsYcz/KkgbIkR9G3jDxZgDzAiaAe8B4FDivAao
         tzsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529398; x=1798134198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
        b=AoNWq/FfvsyH8Z1E8dvEShddohiDY9PFoFGBHsFFLo4GH3lKcfi3o3UAzvsAhT22+0
         BBMqtNZE88nLI9MxSerqlW0t8dRPiiGRCANRDVx/J7rDsJs+4dDg91hzNY0VE8v9bJPg
         c/HVl4mQh//0TImN0u7URYU9magE0//Tw9pk9MJ+qcB5mzQStTMtaZn0elahBEMB1dWn
         Mq8wSzBQESA/0KsxiNh4GAnVi01W78AEayhsbAJ6q9reRoqlHOPAiZKvdvsCU8UokImx
         GLAvVmdQOw03JQWDCLzliKrqrVMHUz7dlp2K29+tFtvdIZgFCRuISThpG4+JG++nliNB
         v2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529398; x=1798134198;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
        b=zOBOzGzcwNt3QyZEJ8oPhNqvrw84F580L8sfqc2/fSm4kR9rKfDcwTurnlayTjveQh
         8Jb0h1MCAqljLWiaE6Jt8Dq7Obh7JSjY8NCRsxfU1sI7AynNJn+TH0TwZA2up6OqTp2H
         tAg+2WUpceSf040zxl053EtyrzVmS+eMyg597uibACZNO1MmOB/JWj/6cGDNX3ljm8hu
         bh2EonzapsHSIMF+Mz4MqKbD7Wd/l03GDhiBT56rRjJA3Q6+jw88nbq7C/Ytmq+q5U65
         QSo74O+d4u3cVPJ9EhQl9YWlK0Q7lPA80tnl1c865DE96IPUOUv74LiJV0/baCxQc7+B
         qEAw==
X-Forwarded-Encrypted: i=1; AL+hErFIVKXfrjrXW3t2S9BCxDj0IQAU226yJpyGlLfGbjhXGdx4u3siqG5+AsSuu+E2ocVok229z2pBt50=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX5ycq+/kcS32GWWyr4yrFixXh1z2C/UQzLrlo0dmqsh2DUy+6
	0yseLKOhcQMSnAljIbEGg9kVs4eMpPCZ/vhPiidYS/bZFhvYVfkUexn5LDAdJWDlkPvYedWPrt6
	O2kATmL8iyW38NVUjXrykrTk97eP+iQB4acTSbP70
X-Gm-Gg: AZFdTZeRiZlgFZmkyR+UxLSDyok/fJ5tpSxdl0ouxbHFjB5R5MVkmY1c1+m4EfLbHZC
	J4mJxT/Ed1BxJQnlNyru6h5ts4aBwd1yztdAJiv0wam/bzUhV90NeMl71dEVNUTVJyJikCtXIXs
	yZr1VE9mRo0qIkuXKog1PfvXw0VKIwgKVfIhQWkq0ykbHtIFYntMrnlqy31ABRuBIw8Fye218l8
	NA/y8bLN2/EnUaOI3naexwh0m/VwegfjVOTj9hbiHaG/dhLhssKs44iZ3L8QWvhEuX/W4oA01D9
	cK9t8W4t5seZ/FVF3iehlyANzDBBeQydgt6P6cbEmLGheTqUYpGQGy6w/J7rrBBrCa1Yeevaqbn
	LfpEPTZc1mZZ0O/awkfxkLsYnef0b5mkp6nrLdgBQh22WGkPd0UpmPWMaaLdO5yX0gdCBILa+uh
	BXcJBMrlvoGLgfr2K90L/uOm08CXFaWpDNKQ26SrTnMzWid/EYw/1M/8oQ9HKi/131lBv6dL7cK
	gSdyPfLQWPXKe4+Y8cemjwb2Z5ktePTl8QPhgCspnHl6h5jjWqudUPaSw==
X-Received: by 2002:a05:600c:6285:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bd9e0bf789mr43380685e9.16.1797529397769; Thu, 17 Dec 2026
 09:43:17 -0800 (PST)
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217071707.2135364-1-kees@kernel.org>
In-Reply-To: <20261217071707.2135364-1-kees@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Thu, 17 Dec 2026 09:43:06 -0800
X-Gm-Features: Aa3M54rDIQkIFbvDOzkYXXVwD926e9QPyWiqAX_PUS-1hHO4XwSZAy-a8z0YXeE
Message-ID: <CAKwvOd=_KJDXpyMhO2HAXh0zjSbXcZYVOvr38m9p1BMzsCPmAA@mail.gmail.com>
Subject: Re: [PATCH] Documentation: embargoed-hardware-issues.rst: Remove myself
To: Kees Cook <kees@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Daniel Pereira <danielmaraboo@gmail.com>, 
	Carlos Bilbao <carlos.bilbao@kernel.org>, Alex Shi <alexs@kernel.org>, 
	Yanteng Si <si.yanteng@linux.dev>, Chen-Yu Yeh <chenyou910331@gmail.com>, 
	Weijie Yuan <wy@wyuan.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-hardening@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Dongliang Mu <dzm91@hust.edu.cn>, workflows@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:24=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
>
> Remove myself as Google's ambassador for embargoed hardware issues, also
> from the translations. Leave Google's entry empty until somebody else is
> named, as was just done for Oracle.
>
> Signed-off-by: Kees Cook <kees@kernel.org>

Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
>  Documentation/process/embargoed-hardware-issues.rst             | 2 +-
>  .../translations/pt_BR/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/sp_SP/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/zh_CN/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/zh_TW/process/embargoed-hardware-issues.rst    | 2 +-
>  5 files changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/Documentation/process/embargoed-hardware-issues.rst b/Docume=
ntation/process/embargoed-hardware-issues.rst
> index c588a71402930..284b21005be38 100644
> --- a/Documentation/process/embargoed-hardware-issues.rst
> +++ b/Documentation/process/embargoed-hardware-issues.rst
> @@ -306,7 +306,7 @@ an involved disclosed party. The current ambassadors =
list:
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM         Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/Documentation/translations/pt_BR/process/embargoed-hardware-=
issues.rst b/Documentation/translations/pt_BR/process/embargoed-hardware-is=
sues.rst
> index 4fdae43d99215..7b8fbf948131f 100644
> --- a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.=
rst
> @@ -310,7 +310,7 @@ A lista atual de embaixadores:
>    Red Hat       Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE          Jiri Kosina <jkosina@suse.cz>
>
> -  Google        Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM          Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/Documentation/translations/sp_SP/process/embargoed-hardware-=
issues.rst b/Documentation/translations/sp_SP/process/embargoed-hardware-is=
sues.rst
> index 15084a29e51e9..fc9e590a74243 100644
> --- a/Documentation/translations/sp_SP/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/sp_SP/process/embargoed-hardware-issues.=
rst
> @@ -285,7 +285,7 @@ revelada involucrada. La lista de embajadores actuale=
s:
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM         Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/Documentation/translations/zh_CN/process/embargoed-hardware-=
issues.rst b/Documentation/translations/zh_CN/process/embargoed-hardware-is=
sues.rst
> index c87d2ecda7d82..8fa47572e7b70 100644
> --- a/Documentation/translations/zh_CN/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/zh_CN/process/embargoed-hardware-issues.=
rst
> @@ -190,7 +190,7 @@ CVE=E5=88=86=E9=85=8D
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
>    Amazon
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
>  =E5=A6=82=E6=9E=9C=E8=A6=81=E5=B0=86=E6=82=A8=E7=9A=84=E7=BB=84=E7=BB=87=
=E6=B7=BB=E5=8A=A0=E5=88=B0=E4=B8=93=E4=BD=BF=E5=90=8D=E5=8D=95=E4=B8=AD=EF=
=BC=8C=E8=AF=B7=E4=B8=8E=E7=A1=AC=E4=BB=B6=E5=AE=89=E5=85=A8=E5=B0=8F=E7=BB=
=84=E8=81=94=E7=B3=BB=E3=80=82=E8=A2=AB=E6=8F=90=E5=90=8D=E7=9A=84=E4=B8=93=
=E4=BD=BF=E5=BF=85=E9=A1=BB=E5=AE=8C=E5=85=A8
> diff --git a/Documentation/translations/zh_TW/process/embargoed-hardware-=
issues.rst b/Documentation/translations/zh_TW/process/embargoed-hardware-is=
sues.rst
> index e8248217e5b04..306e3f354f231 100644
> --- a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.=
rst
> @@ -223,7 +223,7 @@ CVE=E5=88=86=E9=85=8D
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM         Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> base-commit: a0ead7121d71c55e27bf89e312f26903315c3864



--=20
Thanks,
~Nick Desaulniers
