Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796499499;
	b=BO9XyjKLU2S2/AHdnRC7AeT4cmJ+qhWeiHd7VfwF8E18HXc2UNxjyq4ToSDbEc9EyXY1
	 H1sPiqxsj9uDxwFSDwZzFK0GjmAprlKKKc8MMd1t06z3ul9gtiyHJtTxY4v8Nop2e4eA6
	 jb1qNXz0I8BxSNe+Y0e0cNMVYn17/gMfcUX9gponqomuMpVyuWS3z91GlllebxzCVkpCF
	 Kms/u4GxBKPGZpQuIvPdwRrGO7svmYnNnRUsdZB7O0nemJ9W3cD6tglje6lLqRxpLHyyV
	 RCcLgKegkwd5NLfVqWO8qojLFMNmtrTxbwuafhdfIxqEioPOj9KVzb5U//l9WWZLUdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tB2s46sBQooqhZJiE/nV3/FPeuYgYbRdWk41ZE+z5oM=;
	b=uIRm69mgVUc53gjN5EOrY8oweOnyae4IL+GwnfLKj9pIiOi1vqI799AqjJzZMlBK6nGX
	 rmrhIB33jCrK3WWjwd5x46OdTT+hpJscziOtCMpmui58C24JOfh0jflXfn/6lXp34ZEnf
	 DrFOeI6VOTWlzsIAjgZZ7yZhx5jey4Aap3Hxf0XZ3RNRH0hqCglS1/yrdSE8JyFzhT0tj
	 8A2PeMgrx8JRALTGAuFJ27HTmSFMBU5mm+c70Ug+DyksdVjTOtoYynYMJtJlMLg9NEWup
	 CW9pAGjLziR8urVUJCD2sRJEOt8tKiKdS+iUq1BJ+tPN+otRHAwURsoClZFSM0m/W7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CIIqGdmu;
	arc=fail smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07148606A322
	for <workflows@vger.kernel.org>; Sat,  5 Dec 2026 19:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07148606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CIIqGdmu
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921d59aa5d2so14226106d6.0
        for <workflows@vger.kernel.org>; Sat, 05 Dec 2026 11:38:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796499498; cv=none;
        d=google.com; s=arc-20260327;
        b=atpCnfrgCU8wUKESIMgb7z1VjUv50bnw6/7O68RwUnaDyR5OQm+B4g5T8MW4vWrqPp
         935FJ8gUjIB9j0+FbAdXTKMU1uzdKJte9IvpiZztiOdEdiijlymL1kmKipY4bm5HsnPV
         PplbmtZ9oCUswbdvavNi9+ebbYiKLl9Vh6k8EeG8Zj9xYaGMjjZdC//wDSUf5SGT7ByK
         tqhaTLOvGoVAFdIn+ecZWU2/rSdir5ZlleEnAE7bSbKC7U+J/5/IRKkWoSL+TLbbLTKI
         cvagwIC9IxVuEVwCocvT+h3FI4iUjYfY1Yqqtqvwq53sckfr1anhU/LQ8c4KGzE6Z3lH
         VhPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tB2s46sBQooqhZJiE/nV3/FPeuYgYbRdWk41ZE+z5oM=;
        fh=QxWuDV74QJRb0F7H04wlvMQDkNp5/v2uYhWaP1Ml8tQ=;
        b=c1BUW0u1Zzd9azAbAFxI7kX+leDNB+DYTVuX5ZypYrrKRq7YpSbjmkucjgor0Vbrju
         k46mnd/ROZMRMPkVX7PCEdLhPkQfH83raCknz4HyUepIrcsDQYrmR5LoAJmRZfyWq8jH
         1BvDfp/c3KtYvszicIUhEc4UONmEM5oCbnZ2c7HzhXIZkx56dMZmI6obLXO+VNwl62WI
         xN2jrJScE1R1xEhERtF7bHYEgEcg/Mr15m6VJY2jvA9wStN4XI+M8Zu+eciVxETPzxdE
         DzsvH8clrr81Q1yAHQMLbOSWhcpCPj8fUpwGQSv6RJ12zZbJhVXvTMaOJarCMaOlsUAs
         Lxhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796499498; x=1797104298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tB2s46sBQooqhZJiE/nV3/FPeuYgYbRdWk41ZE+z5oM=;
        b=CIIqGdmulHnPTsA7zIMFgtEjAQusOUWpaLCDUZbPns3GQqU1wZJYl7IBpA+Kir1yhh
         v0BB01LH3cPvLGOQB1tMPkv3Vi+JWkXFoEnhxeB4Mv7Nnk+UTC6UITL4QxVZma4IxCds
         +tqU46KIFm1ZafoNtFO3AnQL26kHHJFjyg3zmY7YLT2IcWsHtpdPWmn17Zgdlvy2qx89
         cgz5lJHibb21tSrAVFTPkF+/AU5jmswMGUiGgX/DqnWRS0FEK1Hj9wnNIyqTDF+Ol8J/
         EGfI9PzbogWZWfNbmYiNm38oouR9wMYzFDZgz19nrKVL6LeE4dTGZwwgMZwntDyMLV4s
         ibnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796499498; x=1797104298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tB2s46sBQooqhZJiE/nV3/FPeuYgYbRdWk41ZE+z5oM=;
        b=od4OK8NdIIog3TOY2RcPYQl3Uwm1M/GAbDoVz8r6dAoVdi3DFmOHJOgKdWy3Pe+3yu
         abidujgCcJqxDgl/s5dmr/+SwW/aCEEp5df33nJyAGMGdBdyAJKtfcotHSWo3tyA1qz3
         QQ6HSnweNuETDdMwfev+b9jAo+bL+BFO66b1qymo/YCI0FhYVLxQK2tGeJo0MbPSXH81
         tGpTEwSp9IWWTgAl6va4bu2Jr/sW2G+rw9M71CoukRHtidnnE5HB6CweeH2iXCbAro+o
         c4xUXdV+CK+7RTPOgprS1Bra0tunOSuNZgXTWzM3NJPyW4oq38RgRM4J7USNUULYHaoP
         jyfQ==
X-Forwarded-Encrypted: i=1; AL+hErH3jsW39RqmpurTCZyZchEKMzevmw8D81hoFS9SP+/61evasNsVY8pAu3d5GEGwsgW4+3YHZP9fmhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpF5EaGmSpUq2Yj9PvvRcRwH+FP/9wgUgrjiOWesvtB0pNnADZ
	2Gm9Ikx0CW/y7D72qK7GTXzFH2Z6DjFwEpK+c25XAK/L3xqZtfUNrkItOqnUucydLlRaQe1Q5hM
	oYbC2+w0a1FA5NybHpLdKJnPau++AXcE=
X-Gm-Gg: AZFdTZfuxE+Dg9Yk5YWNAlgH0M1/wXdHImpmQ3UYiteFvqq8yRGCckrNVeD2x9iUJtC
	TZ9Jj34ZGVwheNGBLgsBCFU7/vAmxZoZAo4zdYxuEcQIYDx/xsYdZ70x40J0JONuxniOv1kbxZn
	wdO+aBAmSmj+APzSGcZrTELGf6LP1MjEMOBs6w6J7G1cAf2bXEnXRCEkn6K4QVlO6yG9jNlWTgG
	90r2pVFv0O9WGyzkAy+DFgXr792yz+GvwdiCOc0zBS8u5UlIjtOCXhCg1DrkDwRoTQ73beVxjWw
	xMx3xSAf8zPWdxBHe9xaZ7Mw3SoIox7VGo2S5vNWVPb9DFq3JZsIMWlCec1QSgAUtQ6AemL0Kun
	J0uXpun+XUXGasu7E42XyDPUGAhDLDTxfrC9GmUxacVsn36k0BM7+ShVofiTlfO5ssGHpr0yHMP
	Gw7mgI+U1x5TZEl9tjZMaKJiMygccGLNrARrT+pIpS5W8ELRln+ljxWgy1kxvm+3EeCQUgiCQuv
	M1FjAdwY7Of7t9cidTpxgy4i8ugJtpDJ7bIOe64VzubM6Tluxdk3l8yV9VjXd3s5fTrY1r7X/w=
X-Received: by 2002:a05:6214:2a4c:b0:921:2ef0:79f4 with SMTP id
 6a1803df08f44-921e267f30emr94868246d6.46.1796499497860; Sat, 05 Dec 2026
 11:38:17 -0800 (PST)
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
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sat, 5 Dec 2026 16:38:06 -0300
X-Gm-Features: Aa3M54oEs9ahNqdkAPj5-vXeiJrES8MavVnIraV4wU8EpP6qIwljEzA5y8tBx-4
Message-ID: <CAMAsx6d_7etRorq8BQ3uRf7BegbSA0nxgcMNDONeN+-F6fu3fQ@mail.gmail.com>
Subject: Re: [PATCH] Documentation: embargoed-hardware-issues: remove Konrad
 from the document
To: gregkh@linuxfoundation.org
Cc: srinivas.eeda@oracle.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, carlos.bilbao@kernel.org, alexs@kernel.org, 
	si.yanteng@linux.dev, dzm91@hust.edu.cn, chenyou910331@gmail.com, 
	wy@wyuan.org, todd.vierling@oracle.com, ndesaulniers@google.com, 
	will@kernel.org, workflows@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Em sex., 4 de dez. de 2026 =C3=A0s 20:27, Greg KH
<gregkh@linuxfoundation.org> escreveu:
>
> From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
>
> Konrad is no longer at Oracle, so remove him from the embargoed hardware
> document until someone else with kernel experience can be added from the
> company.
>

Hi
Thanks,

Acked-by: Daniel Pereira <danielmaraboo@gmail.com>
