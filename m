Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586292;
	b=D+WtYxZ+UPKvq5nsZYB4F7nZjSKSmrxElqqyG9i9T+hXQNxPjJwRCfw1rz0k43MFprUZ
	 XZ6NLMDseDll+uIubOYP5FpSRV8+oy8QMSiFdO9eQTAZZEUaBOVkibjYYNZmVUmwUc+b0
	 UeSQukFxy88RBQeaVISDTRC9oekW5guku3L7Awu5U/wA/oUaBVFDQ1JIh5QFahNXnZsJf
	 zXcP5cuY/Cmbd/NmNgFMQD+tDlWM2C1LezZazvZTWrHj/OrAwbV31SDERqNAH5xmOhQmx
	 t9yQWLLzXtHmr33xobWMKdh8hbOzPMxOMX1eFnEXsHwFTFYx81zQsY8yDVHDj1ETMug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SkzdVcNEdYmdeEQ/L8oiqTsCw6eifYVPzmI8XpkseVs=;
	b=hLhXgbg9G54TgZ9ziCDY+5j+xix1MbOw8dohHSFxGFLiEJNqp2YS1FGXsDWLCoAkiRyQ
	 Qe5db48qJ3mjk4VvVDowuDtfSN3am7WlQuqkOAWJlp9E+AG3KR/gC4IzElZ0/GSMzpCpl
	 q0Wi/hT5stKJQZQh4cbSEQDboc6XtbfwAYrpcqFEbG0hCkyH4bv5D3+cDH2jIANHCpzP0
	 XjhV8j0noQrDPo+zbLkM2l91LoYLTNUIR8Sex79bHZWpq67RNTiVK8dw2bbHOGvqqzxX5
	 3Wg1t4/PVrHSDlj49HSljcQxOuYfzWc487yMmO4PYjXeB6o3b2NhLrE0fbN8yikk65g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NYRc1fMr;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A04E606A32F
	for <workflows@vger.kernel.org>; Fri, 18 Dec 2026 09:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A04E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NYRc1fMr
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so10502925e9.1
        for <workflows@vger.kernel.org>; Fri, 18 Dec 2026 01:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797586290; x=1798191090; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SkzdVcNEdYmdeEQ/L8oiqTsCw6eifYVPzmI8XpkseVs=;
        b=NYRc1fMrMY7GPDuTiEsFmpqOAlNjBt1aoUynY0HDCLpR06CY2qwHAEPiAXA8R3hant
         56NboLNwbX/6gc/R6Xd7vPJNyx4BlNEdE8rrmKMDkGjITeMnox+RVofflG9y6lAhfDRV
         SFAs0Qusy63gfgT2H7IhQwgTytPJz862pWBzRYMTd2k83CBHEKgikDy0X15QstZEVF7z
         MZZI+rnia3MnspsmMD09A8SYIH426gENvAJgme3rCp8nvfS2IXSX137D/zBhg/rMvUSS
         tbkLtWEyWKehxAlDbqzAiqPWL9zvlGvkcY8soaBZzg5TcW4bkcVPWDnGu9iyLxkcGqit
         BX2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586290; x=1798191090;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SkzdVcNEdYmdeEQ/L8oiqTsCw6eifYVPzmI8XpkseVs=;
        b=ggFbFMk7LFnfd45vN5+QorTK0X6OVY/GbVYaBPjS0yGWxMb8TYV+7k8+YPGl84ZjFj
         2hIEHACAw8jug95SIPEI9lvEOPCkQfxE9df9mDED3eV0uD+yd6keMXCyPkdWoMYzCV2X
         2+7HWlyl36T1BIs/ibWYL1Ts+rdZObpotuJz4eevcQeizi2UDTUSBsCBxqIp6dM+DXJt
         1KVcrwW9HLqvBR0/A6oEriQuax8MPZZHijoqv+27PUdkArgW02Sfxpt/BBGrb763Iw5J
         7cjc5Qce/ZfUaQGekppjOs8tHhSO6rop21yrWqklLbG+DDD2LgC0LePUp66woYB2UdIK
         v7Dw==
X-Forwarded-Encrypted: i=1; AL+hErHsaOy7ly+RaRs0c7qDMrlKoTp79Cj/HCgY+HnEyT1X6RY893Ojw0TMf9V7dF2XEAYxkdk5dfOBrTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF75bujaFhk99saeJ5n2T6m8HQ43iiQziLotkqoUFB3Fa0Vl2jJ
	EcmejxEvGufa0FQdC13XS/4ZuJHjYEnrV+nJRY9CC+dzG6CUHLi5Bgt+Hqdw+R8VKz0=
X-Gm-Gg: AZFdTZeriZrmTtnwToeUQozpUUceYB9cEwtxNRj/SwWf1m55V1Bk28GOOTfD1AD0IpH
	mXh+q5wtFIG6JUDbWa3SokFR/Ux/VAEK+TO6y4GpkQeM2RvSyCclxn582I5CaGRkiZdK4zW1t5L
	kgB3aAtfRP2bamilgSWqpc5KN+WVdGPRW8RlSd6blBf157mST2j3nJkj4mvZwh/w6dGxvBHgxyb
	bSY03FmH27jcwiaC3LR+IVSqmSqlwv6tU/Gb6eAjIPuBx5+pQRhvdYLk5QIewKyB1oSeuvjUIbq
	xQgBpvIqnGMXMrTUSAmaqyGsLL6yDgiXT3EF/Ae3sZyjQ9c7yZpSTZH68et2aiWZIYHLGPQ63pR
	qzhGslRE0QUmT/tNx7nZQbnrYkTOKZoVlr7ip1F7MNOLOQx8MU25wPAtiDc7pi8dEZZrSZQBySk
	xjYe+oHedwykoPAJ4ZrfopunpGaz6KKVRo3xjVlLvbCkwDlVh2dl7TRujROGH7ZlPbIyAwq203f
	zRd5n0wVNHM76Ew4HVfk2XdDo9E/T0Nj2ob86t15hjY20+Uqrq+MCSF+52yDRX59hFFGoKEYxPl
	XKbQF4SRick3U/ye2f7prRGW1u0EVFP8wTlwYSlU6J5f+YCmVdzWvmorleU274f2tzhCs7aPgIi
	rzsQuno4pMpy6ViRspg/K8GwsH7yixPMTdYQguOtQ6SX0OndJDlVxWRZuC7p68Ik5d8Ctyw/JlY
	IcAZTKeDNNjx/VahXZ2/mfuSlyKWPb1YtXPsOs
X-Received: by 2002:a05:600c:3144:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bda1f263b8mr65763525e9.10.1797586289835;
        Fri, 18 Dec 2026 01:31:29 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm269088185e9.0.2026.12.18.01.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:31:29 -0800 (PST)
Date: Fri, 18 Dec 2026 09:31:27 +0000
From: Daniel Thompson <daniel@riscstar.com>
To: Xionggui Chen <evers_chen@163.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, corbet@lwn.net,
	gregkh@linuxfoundation.org, jirislaby@kernel.org,
	dianders@chromium.org, skhan@linuxfoundation.org,
	rdunlap@infradead.org, kgdb-bugreport@lists.sourceforge.net,
	linux-serial@vger.kernel.org, linux-doc@vger.kernel.org,
	workflows@vger.kernel.org, linux-kernel@vger.kernel.org,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: Re: [PATCH v2] kgdb: Warn against sharing the console UART with
 nokgdbroundup
Message-ID: <ayT9bwODv9bu0WdD@aspen.lan>
References: <20261217073956.16265-1-evers_chen@163.com>
 <20261218022301.31414-1-evers_chen@163.com>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218022301.31414-1-evers_chen@163.com>

On Fri, Dec 18, 2026 at 10:23:01AM +0800, Xionggui Chen wrote:
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>
> When debugging CPU roundup problems with nokgdbroundup, other CPUs
> continue to run while kgdboc polls the UART. If kgdboc shares the
> port with the system console, a UART interrupt handler on another
> CPU can consume incoming GDB packets before kgdboc reads them.
>
> On a four-CPU RISC-V QEMU guest with roundup disabled, GDB failed
> to connect in seven of eight boots when the UART interrupt and KGDB
> ran on different CPUs. With roundup enabled, all eight attempts
> succeeded.
>
> Expand the existing warning next to kgdb_do_roundup to mention
> this failure mode.
>
> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.com
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> ---
> Changes in v2:
> - Move the warning from the kgdboc documentation to the existing
>   nokgdbroundup comment, as suggested by Doug Anderson.
>
>  kernel/debug/debug_core.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/kernel/debug/debug_core.c b/kernel/debug/debug_core.c
> --- a/kernel/debug/debug_core.c
> +++ b/kernel/debug/debug_core.c
> @@ -132,7 +132,11 @@
>   * all other CPUs) is a problem [this should be extremely rare],
>   * then use the nokgdbroundup option to avoid roundup. In that case
>   * the other CPUs might interfere with your debugging context, so
> - * use this with care:
> + * use this with care.
> + *
> + * With nokgdbroundup, avoid sharing a serial port between kgdboc
> + * and the system console. Another CPU may handle receive interrupts
> + * and consume characters intended for kgdboc.

This doesn't read quite right. Your patch is an extension of existing
warning (that other CPUs might interfer with your debugging
context) so making it an additional paragraph seems odd to me.

Also we don't need to describe the mechanism of failure. There are
multiple ways for this to break. Racing to read characters from the
FIFO is simply the easiest one to reproduce.

Something more like this would be better:

  In that case the other CPUs might interfere with your debugging
  context. In particular, sharing a serial port between kgdboc and the
  system console will almost certainly be unreliable or broken. Use
  this with care:


Daniel.

>   */
>  static int kgdb_do_roundup = 1;
>
>
