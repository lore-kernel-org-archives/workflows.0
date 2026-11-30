Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037666;
	b=39C5SiTEb9EesrxW56PR1xsm0Ta0I83ucr/6H48hdmz38AYOtJBkcIkYN3zPAeo39/Nh
	 KoMVyntlkDdf2q7gKrlL38HOIMb+3Dugfineqka0ATRi56zoDK0bjqSD4bhdYXcdDLEGf
	 8/r8uXlh4i8gGCd26hHE0Oic2ODTCECLQWrA7wu4V/O/5pMTo7i58yyuuOyReqGewv/G7
	 XmuzF9VwO0z8rtJXXndL85w/NiDZQZ0fgYnxpJbRiTaeiDdDCoWuQQnR8D265KDBNaWKl
	 LGN9CocV0DX3CuwhwCwP92XOaw8cc0he+PaGSNbEfhWU+lDcq58Q6sydcEA/1NFucyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037666;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=jt+wsXaPFq0ObHY+ihmbOLqscIqWV5yHD6xSnU2Mqfw=;
	b=3ZhCDzk4KGNifhemKuVBhclLEVWIUF44iX94rQcxZiSW3sPz1OO3LpmHSEmWUuOoz7QB
	 SKi5PQN3uZWjjexyjRDVcXXyuu5+y5vkxro9gBVSNntqCZg+cD8vlrcT4SeFE6rjFjclN
	 XSPd+fw8+rc+V+LYqhBgeEwN5Z+qOdwCI7FCjDtr/ylK18HXfgnSHib63gVh5Sn/vtYxT
	 Jn8u7fSLVvvi8O0jwsDQ08ppV3PR8PBW/4RE/ZLVBFq5Q1dAgPEJK9Uu/UjAY7aIhRXrz
	 9RxXEkM9GPidZhG/3GmraEnmMszz6w+wjPIF7HQ1YWg2NKuysaj9Aqxm9yjWCn7LGVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Bnu3b1Yq;
	arc=none smtp.remote-ip=202.12.124.137
Received: from flow-b2-smtp.messagingengine.com (flow-b2-smtp.messagingengine.com [202.12.124.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD5D606A31C;
	Mon, 30 Nov 2026 11:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD5D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Bnu3b1Yq
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id B489F1302DEA;
	Mon, 30 Nov 2026 06:21:02 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 06:21:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796037662; x=
	1796041262; bh=jt+wsXaPFq0ObHY+ihmbOLqscIqWV5yHD6xSnU2Mqfw=; b=B
	nu3b1YqSu5ARJCphKSEbDDOLc/dtRgDjBV4QVfp8JJN2kuvASkHqpWbUcQ8umGpR
	cKSAE9GXav7sMMRh1joOUu5I9KuedXEndP5qqjxQnfxpKjUfLixwd0Z/hQcL5ha0
	I5E41TbUszFlNH1Z3Nl4KGQGOhHQedBdzEwWl1qd+VMpr6c1tv70aeCQ3X8la0YL
	rHF4oEEUvRhLqG1OTT93HIgUSq+d2nEaSUk5RJcB6MSrQRl53FCMKiU2bdwBmMpW
	eplErsJ1xZBI83SeGGmMCbLv/J8aGFOQO+jYiTGBdDlZ0c89dhhXYSfv/51fOaAK
	ySEjPFCvP7ssMQgO3yeDw==
X-ME-Sender: <xms:FlwNaxMPBr1SEeWYwECBFAnVIuc7_QpDNaDVluti7P3_L2Q9McXZ5g>
    <xme:FlwNa-xQMiiMNuUJ6Cden4E9sAUmFA5ZSt2X4KIXWSVxtxE6Dl-Xd6rUAgZhG8oem
    DtRLPO_6qdRVa1_nBmxkwEyuLjr7KhqF9sUMTzKMrGz0_ocBQ_B3Io>
X-ME-Proxy-Cause: dmFkZTEVsGpJf+87RjgkbFle8h83W03vsm6xTBWeTbf+0wBzvQ7wARqNPs14E+xaz32bOO
    YaVHg3mKaHTp40hwApMa6zJvrQg5BpfxDboM3dXPZEf3jlctWVJ4lfGennwVZgQixAWCkN
    5OcoRSFII5DR3/O5uqxZh/qEAQo5+B02UFoz5wOgSSMR951uEg39I52PkvCGnp9tNsKp1V
    4mSJjuv6zp0pxCoFwQcbd6/cbhWwFVZqIQPToNI5xfqOCIU3vpg3pecWxyahkiXu7wsWxp
    v+irXXuo54VcFh0+4cHRYtQ87iUqObSeOgBYF9cN8tO8Imz+RPzVwlIu20UxOQe+HsB/SS
    hcP843K+tQ6227mwMohpT+rqDJ2Pq1Hq1A7/gMn5qsdJtYukAdAxFX8PyMSm2Ku5eSwUGQ
    e6DeFloDGlXo/cQMUXKVDMFPI9GADAIPx3WjbMKfk9JbmQ8JEHLRdr9I5S6SgDWxplAM3y
    LBYrPc2ikIo0J8SHkXDY/MhgWTLoay7Cx6IKSdqOH+TR3HXWSAmUfCL61nEBj3iuZUjrSI
    MaXFJ2/8SOvNPyPxZmz2ehRE50enj5kc68CjiL6JST5BOrs5rI1FGI5EDPn/YVEBTmbxX1
    HqAi5r2yluxXJZPKNYLdPzggRt+c9MHjPIma7NoOmlVpI5uTzaeBWyEjUa6Q
X-ME-Proxy: <xmx:GVwNa2laAoBhYyRQwcifOTdJWCUfqPn0CKanqAySlngcpjBhGAEEfQ>
    <xmx:GVwNa9tT6SXpodQxHsu11hmdCdgs1ZUf1w6BM8b26MBvP6QNoe9UOw>
    <xmx:GVwNax99a1SdsrE4uuJ7AJz42cmXhMRwjtdQiB8V2mT6a12FPyNe0A>
    <xmx:GVwNa2zXcqazOtzwTqaw1qdNIUUDJ3k7-KYiit1Ipg_AveKkhm6P0g>
    <xmx:HVwNa5A-7Z7ccTkkp-qfyO2qOSxw0MYPilM3_vakwI1Hcm7zyU9lSeKo>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EC225F8009C; Mon, 30 Nov 2026 06:20:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AFrtl94oWGlJ
Date: Mon, 30 Nov 2026 12:20:33 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Sasha Levin" <sashal@kernel.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>, "Willy Tarreau" <w@1wt.eu>,
 "Borislav Petkov" <bp@alien8.de>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>,
 "Linus Torvalds" <torvalds@linux-foundation.org>,
 "Leon Romanovsky" <leon@kernel.org>, "Mark Brown" <broonie@kernel.org>,
 "Marc Zyngier" <maz@kernel.org>, "Eric Dumazet" <edumazet@google.com>,
 "Hans de Goede" <hansg@kernel.org>, "Andrew Lunn" <andrew@lunn.ch>,
 "Jonathan Cameron" <jic23@kernel.org>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Theodore Ts'o" <tytso@mit.edu>, "Security Officers" <security@kernel.org>,
 workflows@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 "Laurent Pinchart" <laurent.pinchart@ideasonboard.com>
Message-Id: <f42b2a90-c37f-47cc-b543-7ce37440ac73@app.fastmail.com>
In-Reply-To: <20261127182602.2521454-1-sashal@kernel.org>
References: <20261126171926.2766137-1-sashal@kernel.org>
 <20261126171926.2766137-2-sashal@kernel.org>
 <cf3596c6-742e-49c1-a90b-941d300d0b4a@kernel.org>
 <20261127014955.GBawjhw2j2YEUeiG1G@fat_crate.local> <awjopqoCJqwChwnF@laps>
 <awlCy3vDs0fKx1ku@gremlin> <awlNYsu1y8EhYgor@1wt.eu>
 <33c6cf3a-6b18-4e09-bd5c-68ed2c34de56@kernel.org> <awlR9pQUjodcLjZK@gremlin>
 <20261127133756.455469-1-sashal@kernel.org> <awmJ2c87NSDjtSwp@gremlin>
 <20261127143124.1039470-1-sashal@kernel.org>
 <33de19df-1729-4d1c-a6ce-e10e240e0c57@kernel.org>
 <20261127180325.2304501-1-sashal@kernel.org>
 <61b33977-7c05-4d30-9a78-8fc711bd95ef@kernel.org>
 <20261127182602.2521454-1-sashal@kernel.org>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs and a cover
 letter
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Nov 27, 2026, at 19:26, Sasha Levin wrote:
> On Fri, Nov 27, 2026 at 07:14:03PM +0100, Vlastimil Babka (SUSE) wrote:
>>Ugh I'm not sure about inventing a new placement. Rather focus on that not
>>being a wall of text in the first place? Because it really shouldn't be.
>
> The part that's hard to keep short is the logs. Leon had an example in the
> other thread [1]: the patch came with a three line KASAN snippet, and only the
> full dmesg the submitter ended up sending [2] showed that the crash came from
> an out-of-tree module written to provoke it. That dmesg was 904 lines.

The documentation already states what to do:

   "Similarly, please trim all unneeded quotations that aren't relevant
                                                        ^^^^^^^^^^^^^^^ 
    to your reply."

Yes, the hard part is to know what is relevant. Which applie, to LLMs,
humans, cats and dogs, unicorns (no, not unicorns ;-)...

Reminds me of "Why is it called common sense if no one seems to
have it?"...

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
