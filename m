Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960240;
	b=gXsXFP3HQSuAFPb0NuKcJr/822tqq5+bwn36z45MPk3kVY6KHGFgWB08SbE2+IfHxExE
	 sicPC9H0+6VrrCm436Pgv+cCPqNn02+iT+oiPOhUq5W8b4ERYrXB14MWwJVh0yxJm52KL
	 hfaXOvdNkXiYNfbmPi2i8n1JlBeMu+F2v1ea1T5A736TbZZVpZXNiim8qVokHb6VghdAW
	 CJbQbFfEoWO9WcUd2aF9k4A6ZalBzjKLTPP3uBwP6S7TFNgqiIKM2oqRiXBFHiJKmlZlA
	 uwLCf9/0wclxT/0yrYL3pqPT0l2eDrj8ryp2Kpj4Ara+7EKuADr6PzAfKAlW/x9BuKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960240;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rcXWNnWWMspGFJX/JdSdJwMaxnnf8u3nk2SdAFdhRHA=;
	b=eFQLRhTFbqOyuCAV3UYAz7naqpkuB1aGAHo7m/0vqu7t6PiMRbZ1rNCBLkT6RUaUboKx
	 gbV82FXyd9nLMgojyt+xwCJxOciJClIW7bHp0R61MNpXEVZ7u5J/BhlYVwHrEY86kqheg
	 MGLEP2NXiJfvbroJsgVrGVyAJlqcOySW2RTlaeqWZVlMt0R7p9iB25VE4FkQGbgyNT1X+
	 limILswMxyMsjIZ4MarKIWFKIb+EQKZWbdXPUCcm4hO5dohu8UEuaMBTjmsNr7Qkb3SVN
	 qcDeTTNed3B1kMq8oTXwWttCFRRacaDR3C4FPB6R0w3dBLkc1OuX948YISBukQj7SPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mKw90/Ge";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1A5606A327;
	Sun, 29 Nov 2026 13:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKw90/Ge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6E2F1F00897;
	Sun, 29 Nov 2026 13:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795960239;
	bh=rcXWNnWWMspGFJX/JdSdJwMaxnnf8u3nk2SdAFdhRHA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mKw90/Gess3FObsHQT4bXAPdBIvGimFpUMVhv+Q4o7VmPbyf0yRfWaY5ecX2R1z1W
	 sgBELgPROJNYF7PsPHyW5Q4LhN6kzvmeK1DMPpu2lLaz7azEBlHV5+s5AO7V057UTj
	 Ve4/Jc4Pr1sMKrfHmQUgvWpHM+1bzxTvAkbZ1McsL1iF/2BqT72Q+FnsesiWNR0yAP
	 6zU08vUMlSQdnhcL+JfflCUn5XBCW22p+3vEujcEn9mQOvLigNgpqiy+xpq2KKfPv8
	 Re/+xwDuzkXqqVA4FG9W81M6WmGa+clODBilyD0JMQf27mgAR4uib9LyzuAk7EVln3
	 zqIdoZ99EMpKg==
Date: Sun, 29 Nov 2026 15:50:36 +0200
From: Leon Romanovsky <leon@kernel.org>
To: "Liam R. Howlett" <liam@infradead.org>
Cc: Sasha Levin <sashal@kernel.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Willy Tarreau <w@1wt.eu>, Borislav Petkov <bp@alien8.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Mark Brown <broonie@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Marc Zyngier <maz@kernel.org>, Eric Dumazet <edumazet@google.com>,
	Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	Jonathan Cameron <jic23@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Theodore Ts'o <tytso@mit.edu>,
	Security Officers <security@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <20261129135036.GL774860@unreal>
References: <33c6cf3a-6b18-4e09-bd5c-68ed2c34de56@kernel.org>
 <awlR9pQUjodcLjZK@gremlin>
 <20261127133756.455469-1-sashal@kernel.org>
 <awmJ2c87NSDjtSwp@gremlin>
 <20261127143124.1039470-1-sashal@kernel.org>
 <33de19df-1729-4d1c-a6ce-e10e240e0c57@kernel.org>
 <20261127180325.2304501-1-sashal@kernel.org>
 <61b33977-7c05-4d30-9a78-8fc711bd95ef@kernel.org>
 <20261127182602.2521454-1-sashal@kernel.org>
 <iesgqewdy4dou4owj5lhgfq23jcydmvs32qdgil6cklt4br667@bfvlauc3jyen>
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
In-Reply-To: <iesgqewdy4dou4owj5lhgfq23jcydmvs32qdgil6cklt4br667@bfvlauc3jyen>

On Fri, Nov 27, 2026 at 02:30:23PM -0500, Liam R. Howlett wrote:
> On 26/11/27 01:26PM, Sasha Levin wrote:
> > On Fri, Nov 27, 2026 at 07:14:03PM +0100, Vlastimil Babka (SUSE) wrote:
> > >Ugh I'm not sure about inventing a new placement. Rather focus on that not
> > >being a wall of text in the first place? Because it really shouldn't be.
> > 
> > The part that's hard to keep short is the logs. Leon had an example in the
> > other thread [1]: the patch came with a three line KASAN snippet, and only the
> > full dmesg the submitter ended up sending [2] showed that the crash came from
> > an out-of-tree module written to provoke it. That dmesg was 904 lines.
> > 
> > It sounds like a bit much for something under the scissor line.
> > 
> > [1] https://lore.kernel.org/all/20261125125739.GA14811@unreal/
> > [2] https://lore.kernel.org/all/20261122103855.51859-1-lee@jaeyeong.cc/
> 
> I find it hard to understand your point here, Sasha.
> 
> Are you saying we need to invent a new placement because there was a
> dmesg wall of text with details buried in there that might have been
> overlooked?

I don't know what Sasha meant, but my point was that the stack trace in
dmesg had been "trimmed" as in the example in the submitting-patches
documentation. That example omitted very important information: the entry
point and the full call chain.

We did not need to see the whole dmesg. It was enough to show that the
entry point was not in the driver.

missing line ->
[   13.917427]  init_module+0x454/0xff0 [mlx5_dct_repro]

in the commit message ->
  BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave
  complete
  rsc_event_notifier

Thanks

> 
> I don't think accepting a wall of text will solve that particular
> problem, but it is currently why more reviewers are quitting.
> 
> Thanks,
> Liam
> 
> 
