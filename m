Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898422;
	b=zzpPybvj+cwb85/3Hx3EWkn4aI3QFuRzDtSYjJMYZyjGebOCzOCzx3JW6GOt+2t3hvKZ
	 KW2ZouvS53yPJiNtoJjuXUT/YGbEG1Ub6/TgQEorh6GGJA2g0UnNERTLk78Bh/ahkgGio
	 roR5jUH8rxReIdqbfT5b17pvLG9sP3ZWivWR27zi1/IfyZX+6FmUrZ4p0W9FqUq9/Viy1
	 eVRxGhBg54YfWfijBHu3PfYzT9IBzWRhnD9lVoYHkfRcpsKfzn1tWkxQUqdaKKNIW9/iH
	 8mxkhNSZGFRsnbMEH9e5DL7N3kwRKsM9z651hI0GttRkzLh3KFK3zfNijKt0FqE9usg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898422;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ZCzI+vBmybB2YrP/J1Wyjp+QI7BZiHcj9EYeo2RVaVs=;
	b=IVGpJ8bt+qF23P4LDyzpdSjYQadcdObjnB1UhilE9UYi71FwBcpPkmicQBX+12tJdjtH
	 3pjVtA4IQcdnnoqrCSlsFmwZ6xLL7EXg//5sbTQ9K4G+Uw0Yx0cqmfw2yg6+Z/+eEXdUR
	 3HMAZuEcfeg/j2oALcbP9nWXlSFMWrCqJZApR2VJS77L3/DqO7MzDYqYWIWwYXF6RhH+N
	 u4/I89GX9Im08Pi3pWiki8kg4p4WYZQyrfFaA4fxLo07KU/UtLuPKsWAfnX5nbbdX8+Cu
	 sMbje6MpovXy87cTYd49oOhDm+hri+0+aOL1J+jxrtG+Y8ChyN4wlUqHyVDTXJxGVUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66408606A31D
	for <workflows@vger.kernel.org>; Thu, 10 Dec 2026 10:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66408606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7db23484485so642973137.0
        for <workflows@vger.kernel.org>; Thu, 10 Dec 2026 02:27:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898421; x=1797503221;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZCzI+vBmybB2YrP/J1Wyjp+QI7BZiHcj9EYeo2RVaVs=;
        b=wbhKUjNbjjYuQ0G7866gf//XcN290/D60KFxjleLQLQXzlaXdgn38DHUr8n86/KxL0
         Y6+wBsAUdVA5zn1AYZXylXshDfx21BgumcMb5Ikvg8LKsY+Pfb9z4pvN42rI0XOk6KD0
         iP5v8mCvqGA5pSb2qoUR6vbUrMfVwPyEVm2NK6UdfyjsS+5/ISFtXf+kLVPVcOTLDkXo
         pNMLmQ9z0TYLnPLhkkh3+rCNXjwD0l9JGdxMr0psby8Esk9ZRE/SJbAqKb2+RE81Gy6m
         zt+tMBtQdwDexXRSU4L800KlTMzm54aa91yeBlrgej3ablfabkUWbpPwpwcxNNn0xlsl
         ApaQ==
X-Forwarded-Encrypted: i=1; AL+hErFGAt5u2YzHReb9YYm/yAmpJr9Ev4T0dSKuQxvcCro2ai4vZD9V/GFxpmyldp+tlorQInm3Oom1Rrg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGHNraXY9DHPd+ByddFLxn2+y65wubje3S6E6aE4Ot8yE+xe89
	F16LHzKwZZ74VAoW5mCHM14pBn1oBcT5SPrCajbFFFmLkFFgt4KsF7bs4K1Wae2p
X-Gm-Gg: AZFdTZcaLIWljXCaCh3nqf437H5T3cbzAfyfMtEGpsFqfjfd463Bt/1mLfK2iko0a39
	I70bTbdjsK79A0JBqUwZNSGX1wx3z4gjhjAlOAqSXxcVjZ3JNm69l+PAnqCzpSVMFasu/UNj5fY
	TMiQxZ/7c/3NIv3dXTrC007/h0wbjkEoGBjlxM61suHVTTZ4f7VG471//hBi1i1vKDuXpo0BwYB
	jl+mQLi+zw7UkhpG4exNL9CcCC2OZ3iv9+OPzlOrfY66ZEV5ZE6j+K7V+XoAYlQ8wRBPLi/MYUn
	rnlOpJiEUi4eLMTEj8PfmaZZjVodyOcVOtdbeaNkw7oPExOpMqy7S8mnixeYu6c6QpAzCgZJwuW
	tq+Sx7Kj/PhZP/6yicgVBFSWQQY1lWWSt2u1LFqTDM6B28eCFo44rblW0vZnUGzkjuEh1R0fA0a
	2XexkGjNSG5IyjdDF3+ZWaQ5DLcpO4EvuTXReMPryB2Cm9ekNrxmeYPnv/2+1Ab07gZMaZ1vZc/
	PZuQFsFXRdSYAfMAEWwMJyCxBt5VN/uGlgsm6hzeWKGcczh/Hvew/BDgoYuGAzCAix0cm4n77vT
	dY41tEQ//c3fELrTODZrJ1Xf1h2PJFxJ/Em4GxXTk93COVKEX7QjF3W2iEj+otk+hdefBdrNrhr
	EHFTy0wz5Zc8z5g==
X-Received: by 2002:a05:6102:441e:b0:7d2:7827:c01 with SMTP id ada2fe7eead31-7db48fb1089mr2648123137.28.1796898421234;
        Thu, 10 Dec 2026 02:27:01 -0800 (PST)
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com. [209.85.217.46])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484c6e67sm1958326137.6.2026.12.10.02.27.00
        for <workflows@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:27:00 -0800 (PST)
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso631565137.3
        for <workflows@vger.kernel.org>; Thu, 10 Dec 2026 02:27:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHQM3B+l0A6t39mjsMpb35MxMpDu6nw0J+XzqZZbRtwyiyIGIFPoH447kIfoKcS2KcAsKxs4/e2+pU=@vger.kernel.org
X-Received: by 2002:a05:6102:943:b0:7cc:2daa:90ee with SMTP id
 ada2fe7eead31-7db48ee0944mr3708124137.15.1796898420737; Thu, 10 Dec 2026
 02:27:00 -0800 (PST)
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210101755.2043272-1-johan@kernel.org>
In-Reply-To: <20261210101755.2043272-1-johan@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 10 Dec 2026 11:26:48 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX-8SQqgJd-dM6C2H1qJsDHgek=JNWMkbfxPimi2QcnuQ@mail.gmail.com>
X-Gm-Features: Aa3M54qbvGzhBtuXMYY9xNJzvqhwMeCuYFxt3ie0ZdyJ7v0kAIu4qu8reiSOxjo
Message-ID: <CAMuHMdX-8SQqgJd-dM6C2H1qJsDHgek=JNWMkbfxPimi2QcnuQ@mail.gmail.com>
Subject: Re: [PATCH] docs: security-bugs: add key points section
To: Johan Hovold <johan@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, security@kernel.org, Willy Tarreau <w@1wt.eu>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Johan,

On Thu, 10 Dec 2026 at 11:19, Johan Hovold <johan@kernel.org> wrote:
> Add an introductory key points (tl;dr) section to highlight some
> important but commonly overlooked instructions when reporting potential
> security issues.
>
> Acked-by: Willy Tarreau <w@1wt.eu>
> Signed-off-by: Johan Hovold <johan@kernel.org>

Thanks for your patch!

> --- a/Documentation/process/security-bugs.rst
> +++ b/Documentation/process/security-bugs.rst
> @@ -8,6 +8,17 @@ like to know when a security bug is found so that it can be fixed and
>  disclosed as quickly as possible. If you are a maintainer and received
>  a report, there is a section dedicated to you below.
>
> +Key points (tl;dr)

Upper-case "TL;DR" is more common.

> +------------------
> +* Always verify findings against Documentation/process/threat-model.rst
> +* Always verify findings against mainline (or latest kernel.org stable)
> +* Always include a properly formatted patch with LLM-assisted reports

Shouldn't LLM-assisted reports be optional?

> +* Always send reports in plain text
> +* Always CC maintainers
> +* Never send exploit information to a public list
> +* Never CC the security team when sending messages to a public list
> +* Make sure to read the rest of this document
> +
>  What qualifies as a security bug
>  --------------------------------

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
