Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419317;
	b=LcPapATN4A6hb3A+OIB6VjsOG4QZysdhkrUPsgq6ZP1Rk805OPbktNLUF8bt8Hx2FxwY
	 6Wp0sF/bupXsFym0tGuBV/XzWIFQBn3P+MhyK1Y18/jEAa4ZCgLPrKEJr5Mhgg7qaFlAt
	 xBWBu50kLaVmVmnQEe3xo+PxH4VU+rvTPkCFvVaho9sj/kbUigtP/c1dKb6DfFgxshNmW
	 HizPR0yYyda/Zc685E1wAZNUKtUa+Du1eIfzA5Y67YJyudcMNYfd5YIqeioJOfIYFndOh
	 nmibWWZ7+uYKRYZ+fEY9p8OVbTas510QaY2uiO4zkx+iQNY7o/aYTxL7wjXAeevEt3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YD5eW4EndIxLjxZNHpmu2zpqXVStGeGk/EYU3ODKXDc=;
	b=lTYcxpPIXSTcJ3hn0SBGgiOAp1W9YRHMKuurL84LNYN8tDCCSzahIDBbJXzx1IQq8paZ
	 n8qYwiPe2d3Zl+b+p23nMhqSl6QLm6THpBivmRf7+jXYaF4aHRat+YAESn3jpb1LQPN0A
	 Gbw11kAPw8R4VPDLW1IfcA1LUOW1iNIJJVFsh7RQae7NwzIJYzEmgboxSJyeIzvQem0Gx
	 qu0UUzkCNzfG3M93NYlOb88GZrpmzi34QdLMckefiG5S7ay7T3OnIQe63stBxQZOqg0Vd
	 l1ywubqB0yPaEkgZkPbTAclUB5vYLFdvnLC5PrV7kBzqOfFyRg+jw42zmiU6tKK6mXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S8JWMMHu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385CD606A32D
	for <workflows@vger.kernel.org>; Fri,  4 Dec 2026 21:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385CD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S8JWMMHu
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1209041f8f.0
        for <workflows@vger.kernel.org>; Fri, 04 Dec 2026 13:21:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796419316; cv=none;
        d=google.com; s=arc-20260327;
        b=bVZJk0G5VC1MJ8p1MilWwIEtZ9iwQD6wwM0YSFFmd9FDJOH2w1FQewDnQd3PVbIqGz
         kd0/TsDuwfJ3mo9PBFsJa7RktFzY//ITRmcmAX0BlYhDuNvjW8vxepnQ8EyWcf94bhfW
         Pf3TanMrqgEvAnY+rmkgsJC6mE43Gr6+fdPrsWHfs+aPX22XctiTfkUzIYRMzL9T8IeR
         Qyx/1C2TD6eSQK3pmaJt87dO0H5sXOSPuLX60C9Tg3CLMSbU1jnccI8GOgyEFRctQfmU
         LvJaQn0JnsMfn2QLdcSsSZptcKyOpGsKqhRYrKsLWSfP6wEJ+JGhqri0jnf0ysVhIXzq
         F6jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YD5eW4EndIxLjxZNHpmu2zpqXVStGeGk/EYU3ODKXDc=;
        fh=hJwmP+3ZZ+gL6BObmhMALuANzYNqW2tPXalK4bxQyoo=;
        b=pYXgBpX7YopZLp5SyaLG3DNegHQELEOrFr+HjRuNnhWx36HuBDxrJr7kScPqwleuqF
         3ijJhqrBfpwmFqIzfhf/y62fxo3AD7M/hzD92k7TjEpt3EWkE0odODNSVpbn4O0fDoGG
         PG/7krCCfkJPSNOG8WmW50zF1IBQARSZiE4Cc0o4Qmnwx4DmGMyBLxa2oUkvdaKJ4irM
         Ybil0NRK5cV4Ea3nF1jgylLU2TX5g6/+c5iSMOoV+cKqxdx7GD+LIB9pFWp+tqBY+dyq
         hXux2ox1BvJar8krvrEc3/E0xtyZVzE8i9GsmdVfW89DuTVXtCiufrI46xj/0bPlNGvn
         HCJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796419316; x=1797024116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YD5eW4EndIxLjxZNHpmu2zpqXVStGeGk/EYU3ODKXDc=;
        b=S8JWMMHuh9n7Cl+g+J6iOubK+pSwx/t444hYoyiXsdgYtKl0pMBUQWJxJI6uUEcFCI
         1OECfYJWQn5mp0Q+nKStwS9mPthz554tqlVlSN1s4GdwLHp7uD71+EJsduOqMdY9l5MH
         q7UA3vL8shQq//hV9GJPTYAabzGWcPGsGB2WwYx1L39v3wHepde4aIPSzit/sXoHi8dP
         y1R2q+J4yyB8miZBadQiaoCrSUrfpTNPbiZjylyT8wWeg3fMZQBYu93F5rtoeRHCSqXE
         F4Oo/V11NSQTKwFDN6U1fY1BLs3ugcSqMdHGAi16PfWMeSOasf/1P2g0CRrIQcc/+dNN
         xkrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419316; x=1797024116;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YD5eW4EndIxLjxZNHpmu2zpqXVStGeGk/EYU3ODKXDc=;
        b=pEgDFapnmBgqYZDyXPOdl+VhCR6CTiQ1JH/1OOkdKRIIsFTwgKw+6zYBkpc+NY/+wK
         rub9NFwy5hYmlmo3Q+V364DFkBmVNUkplSRRX+B53QbVWyPd5hAfsQPoefiQ4sWPK24q
         8D7u5KRH2XzXyC2hCVOGHtGVn6xkHIihU399QqO/1SNkpcpLQSoY5lZREvFUrUh6XiOO
         54FQCd0yfJygFy2bDVagWUjQiRW1p3JhzUqe8BKF22QaUHI1ZO+2MWBy5LnWaKqEydTo
         TrpJKibul+ngnVnQFrh7ZhgLDUxkms6exkTRm7c3Ey4lGBNi0daR95G2he4axSvJKe1Y
         cwXA==
X-Forwarded-Encrypted: i=1; AL+hErFtX1jHczoNs/rMGGdkAl01T60M5llaMwDMaJj/7EcldmovaMkZsPVosI/VGK75zZgl+2SUTZpkGVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8oCtfL19JtBv3dUxc/j/V+1mAw1QMaiQE008JUoeHoYljiX/n
	8u6jofrwf3u+kiMW+vRHXjBI/CTHG2EM51nDjJq6XKP19rK3aHqzzzn1QjYSldZnlJwBONg7G2K
	mb0i27QBn3+nrmrq3w12S+7kiYbqcufxAezjli8RL
X-Gm-Gg: AZFdTZfwCY+aqLmDqpZKqMi9ob+HR3sWAZJ1TUgChtDvdhmVEy+abfY4Aen2tWQCVPo
	Xr35JbhB2lbsUSenuqDFRBPO8JygfIZOApDwGs3fQN1nzB3uFngQUv51JJtkOEitsxx6YDWyu0R
	SVgUYcOAwj235sm1JrXJiHOumshMpnNUg8Yfdn6U5cmsu1dqzeLL5yMkhA9NiNoYgBS4X2/xBoB
	/+WDaZ6K2SObzM5XGAXMT5dZ8wCQFBaFxHeiRelMZVDZ3hp7oBDbOhh+AeCI8bIxcZ9Q0KQf5tb
	mFqF1UxP9yc3VCINPOLnCtJWUirLCDfs7fJp5hZSg4pPiokpHBDEZlPRv6600PP0g+l/zbaaf0c
	xhMIqV4nUqwtoNcoA6pC9NWv06FfOltCJOaK2yJX6o/m/6/cTNC2CdTFtG0RVfWVXPJXO2pe45Z
	X3KU1ol+bY2/Fu46NSWPmVsbF/ZmcI5rjXlfk8YJXh80nVtPDfCy2xFqHEQAt82Ig5sYb+tpKGE
	ztheflWXsfavXtsGAaLJjRCPFKycfle6kxo
X-Received: by 2002:a05:6000:3c5:b0:4a4:368:409d with SMTP id
 ffacd0b85a97d-4d1e291c322mr6217609f8f.3.1796419315217; Fri, 04 Dec 2026
 13:21:55 -0800 (PST)
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203072001.97054-1-srinivas.eeda@oracle.com>
 <2026120327-prudishly-marbled-5ff8@gregkh> <aaaed0dc-7175-4a67-b6aa-89d355f4caa5@oracle.com>
In-Reply-To: <aaaed0dc-7175-4a67-b6aa-89d355f4caa5@oracle.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Fri, 4 Dec 2026 13:21:44 -0800
X-Gm-Features: Aa3M54pU1xxWtkPM8Iw1pc0W4NgGU2KqXj4mGY-j2BtUl8GkwF_VpFedv78ETr8
Message-ID: <CAKwvOdnCWQaHGRPFmgCJv2rM_uRydxmYhzHMsTrgJWh_8pdxBg@mail.gmail.com>
Subject: Re: [PATCH] docs: process: Update Oracle's hardware embargo ambassador
To: Srinivas Eeda <srinivas.eeda@oracle.com>
Cc: Greg KH <gregkh@linuxfoundation.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Daniel Pereira <danielmaraboo@gmail.com>, Carlos Bilbao <carlos.bilbao@kernel.org>, 
	Avadhut Naik <avadhut.naik@amd.com>, Alex Shi <alexs@kernel.org>, 
	Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>, 
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>, Will Deacon <will@kernel.org>, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	todd.vierling@oracle.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 12:53=E2=80=AFPM Srinivas Eeda <srinivas.eeda@oracle=
.com> wrote:
>
> Hi Greg,
>
> ...
> >> Signed-off-by: Srinivas Eeda <srinivas.eeda@oracle.com>
> >
> > For some reason you didn't cc: Todd on this, trying to sneak them in
> > here without them noticing?  Please fix that up, AND get their
> > signed-off-by on the change for obvious reasons.
>
> My apologies for missing to cc Todd, will send a v2 with his signed-off-b=
y

Is Todd incapable of sending?  Why are you doing this on their behalf?

(I'm happy to catch folks up to speed on using `b4` to send patches:
https://b4.docs.kernel.org/en/latest/contributor/overview.html#what-is-the-=
b4-contributor-workflow)

>
> Thanks,
> --Srini
>
> >
> > thanks,
> >
> > greg k-h
> >



--=20
Thanks,
~Nick Desaulniers
