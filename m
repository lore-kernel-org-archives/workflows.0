Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959099;
	b=jhXOMw8qm/h17J85dKEHMXQeEm479Gko/ixaWP85JQtIkq7H4+FORekxI94C3GcgVk69
	 dAbEd8dDhGSRUE6WnOXWGLK9jh2gCrXMyrjwFi37YFYodkqzO1oQr+dvb5cJnZ0dfSaVC
	 sz82AFUn2r5ifyzgd/0dhe+mzsVoPJZsPpExzQlKXRFuxiLc78Tr9PjsdiH+N2QiYjmD0
	 FrF1U03pahUN8bFpmuAfgpnYHNIZNBQxZR4V8+tbqU10cEtN5VlACQ+6cQhBlvbt9a14P
	 OpWg1/RJJhy5d80sngcH8vmUxvoYqYo5lpjsZMwiT3AUWIwDOneb9s5rZoap2beLpsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959099;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u/rI4pR0jAyoRzQSOI5dy4Z+LG6/8aTj3WFCoLVom4U=;
	b=uZPY+2Xnc/jdb7u29hovCcO6uO9IbBfX5GNBqLvg+xK2QDkcj9GbXo5+IuJZtEaUlZC+
	 n832U1qGP+OvhnBuKd4BgvmaMCP0C2eBYus6WP0ZBPzlaDIQCFkAREgBamJaTuf40VgJa
	 hB/FR66afUDMVA9EmNK5ov2NXteOOdaRBzifKXqFfl8av0ufWXvLcRLUj7WT/dmbz1Hq6
	 m2Ecs4J8Q8uKVGTvl8rGduV3/dC8UQGYBHTjZMyld1xmtk8UahOFMmuj514wcbLeVdvkp
	 eXjLoZklLzigpZtmXTxXoBgewg/2D3a+zJCLoOpzP7enWmZc+ES9zwFs5vVXytztQfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lL79L7pM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B89606A32D;
	Sun, 29 Nov 2026 13:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lL79L7pM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 442EF1F000C1;
	Sun, 29 Nov 2026 13:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795959098;
	bh=u/rI4pR0jAyoRzQSOI5dy4Z+LG6/8aTj3WFCoLVom4U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lL79L7pMwcoHs5d5ZZJd3977pOObp0I+mgWXls/4rSpukNmOrzIXHACAizPJtTgCa
	 IZf6tHKl6yFZSBACwGdQDpv5sTl6tFmoHFKxbDUWpjsyIQtu7J0r1Pazkqn+FeAX9p
	 qrkWD/oBGzPak6cahJwiUr9hFb9bk847MKArXHRBOAHVn/3/64EsmhaAjLtznlLjgM
	 IhKxRTC2eKnI52k6658zwXIdlk68kcOTpRmJ+cKUk6VbNeqNHGGvbzE0FuuDNrlAR2
	 Hyr2Gt+f38wxFosQLKicvv/5gCvVurSkDQtwxbD09eFTgXsv+/nh1GAOz+mgBPkgi9
	 NWc3gKrPA2DGg==
Date: Sun, 29 Nov 2026 15:31:34 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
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
Message-ID: <20261129133134.GJ774860@unreal>
References: <awjopqoCJqwChwnF@laps>
 <awlCy3vDs0fKx1ku@gremlin>
 <awlNYsu1y8EhYgor@1wt.eu>
 <33c6cf3a-6b18-4e09-bd5c-68ed2c34de56@kernel.org>
 <awlR9pQUjodcLjZK@gremlin>
 <20261127133756.455469-1-sashal@kernel.org>
 <awmJ2c87NSDjtSwp@gremlin>
 <20261127143124.1039470-1-sashal@kernel.org>
 <awmU4L01OH9kWEVv@gremlin>
 <20261127153902.1320179-1-sashal@kernel.org>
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
In-Reply-To: <20261127153902.1320179-1-sashal@kernel.org>

On Fri, Nov 27, 2026 at 10:39:02AM -0500, Sasha Levin wrote:
> On Fri, Nov 27, 2026 at 02:51:35PM +0000, Lorenzo Stoakes (ARM) wrote:
> >On Fri, Nov 27, 2026 at 09:31:24AM -0500, Sasha Levin wrote:

<...>

> >Where was this floated? I didn't hear anything about it? Was it another
> >decision made by a cabal behind closed doors? :)
> 
> Hallway track during LPC mostly :) There's no "decision" here. Folks were
> raising both concerns: "the changelogs are too long, they suck for humans" and
> "the changelogs are too short, we don't get enough information / the AI fakes
> stuff".

People are not complaining that "the changelogs are too short". They are
complaining that AI follows problematic guidelines and hides information to
trick maintainers into merging patches.

Thanks
