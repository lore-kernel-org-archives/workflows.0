Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053062;
	b=U2jc990bEg2pb8vVUzpRu5iJE8XIc6AQB/I2PXuS2xaorp5V28iDcq2uTlc2rumQY69F
	 Uqh3IO9nTSKIVUbmlAeryWdoqwe1fFlHcf26vgo6iSzYDtJkennduzin9oDxEkGMf70Ix
	 ZH6g5W8clOv+de72hhAGNP8kyhwKSLB+nm8+d9Nbaay37xTWtl+JwFnoZQtOHgemkvLjG
	 vJok40zbdSiphdTt/qG5kQsFzclbEUYPpVWU+TCWClHCQkJiuQNQsaTcVe0I2aok5IbQ3
	 nUBttSDNTkE7mrsVjwp4TlSts6vJ31rqAe3aR/mLSizSsitdHWFnqFK99vAo5rgMXoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053062;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lM81wyMInOCzZFY/dqrtesruYlPI6nNy4FWCg/YhlNg=;
	b=K05d4a/PXIhhxySFLZTykonpc9YylE3k9pgePuSGcdXtbHMrNzP+5BrH+J0a9GkBCJ2H
	 lEcnVV6U5EPvRNCzwF2a0aDPVqOqCLMKuxeEWZiH0+nUD82J37mpI8CpEGQvNNAsuEbuL
	 rfrgXyD+UnJgknxa1pcXg9HJbUPe7P3oKJnLWWpunSPluL27jl9WVcn4K3xwfY013vRbh
	 86+5r4dyxEv/yiHy48gwk5dVy1TR+ouGADEVdfoT6UK2K6QMPhjipnGsZQL5IbsWJNtTP
	 csdcmWN6bElR9PMrXe4alXP/bX5Fr8Dk32ujzpFGHPMjwfuLfXJ4NE3nrgtHgYXWy9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i60xuSf6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2333D606A31C;
	Mon, 30 Nov 2026 15:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i60xuSf6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3E11F0092F;
	Mon, 30 Nov 2026 15:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053061;
	bh=lM81wyMInOCzZFY/dqrtesruYlPI6nNy4FWCg/YhlNg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i60xuSf6/Wg6pV0Fh1gbVkWBD4RFpeE8i03uqAReP5bIf+9Luo98tUIHu5q7sdBz3
	 ztPynlHOLK+av4MaBb0j347x5IudcQ5RciLjQ6Jgz56+gJjggPzMF3otM5P4mZ53Gi
	 GVje7kFRaM0HoGCcyU0kWq75Zbg7whxehzGorlgyzvxtlemnJA61AGI+LKddGqeVG6
	 7EDkDdxmRKsv2e+TZxY+mNosoORVuQzJwr5com5l9GuaD4HA8n9DaadoeYf1sP/LcS
	 huVE/ROQsmhKr2crOCPDmdERpPKiq/xIn1xWpyWpLLdflgZfgQYaoRyTo5MB88gkkU
	 CsbhmWNkw6d6g==
Date: Mon, 30 Nov 2026 15:37:33 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Sasha Levin <sashal@kernel.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Willy Tarreau <w@1wt.eu>, Borislav Petkov <bp@alien8.de>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Leon Romanovsky <leon@kernel.org>, 
	Mark Brown <broonie@kernel.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Marc Zyngier <maz@kernel.org>, Eric Dumazet <edumazet@google.com>, 
	Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	Jonathan Cameron <jic23@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Theodore Ts'o <tytso@mit.edu>, Security Officers <security@kernel.org>, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <aw2XZmRzF4rMXdUM@gremlin>
References: <awlNYsu1y8EhYgor@1wt.eu>
 <33c6cf3a-6b18-4e09-bd5c-68ed2c34de56@kernel.org>
 <awlR9pQUjodcLjZK@gremlin>
 <20261127133756.455469-1-sashal@kernel.org>
 <awmJ2c87NSDjtSwp@gremlin>
 <20261127143124.1039470-1-sashal@kernel.org>
 <awmU4L01OH9kWEVv@gremlin>
 <20261127153902.1320179-1-sashal@kernel.org>
 <awmrvCPm6ZI7Yd7_@gremlin>
 <20261127110851.ce0b89df5ad254c9f2125801@linux-foundation.org>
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
In-Reply-To: <20261127110851.ce0b89df5ad254c9f2125801@linux-foundation.org>

On Fri, Nov 27, 2026 at 11:08:51AM -0800, Andrew Morton wrote:
> On Fri, 27 Nov 2026 16:46:58 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
>
> > I've got the distinct impression my views are not welcome on this topic,
> > rather had that feeling from the start
>
> I agree with everything Lorenzo has written!

Thanks :)

Questionably, I decided to re-engage here.

>
>
> I dunno Sasha, everything here seems rather .... wordy.
>
> Has anyone tried this:
>
> - find some tens of *good* changelogs
>
> - get it to crunch on those in order to
>   generate how-to-write-changelogs.md
>
> - argue with it for an hour, as always
>
> - add how-to-write-changelogs.md to Linux
>
> ?

In general I think running a bunch of different models at different levels and
figuring out _what works best_ to achieve that goal is probably a really good
idea!

Then you could say:

"I fed in X AI-generated patches to Y models (<brief list>) and found that this
reducing commit message size by Z% on average, I manually spot checked and the
content remained reasonable <or whatever else here about it> etc."

I think some experimental data is tractable here.

--
Cheers, Lorenzo
